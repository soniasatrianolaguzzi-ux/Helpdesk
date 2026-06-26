'use strict';

// ─── STORAGE ──────────────────────────────────────────────────────────────────
const STORAGE_KEY = 'helpdesk_tickets';

function loadTickets() {
  try { return JSON.parse(localStorage.getItem(STORAGE_KEY)) || []; }
  catch { return []; }
}

function saveTickets(tickets) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(tickets));
}

function nextId(tickets) {
  const max = tickets.reduce((m, t) => Math.max(m, t.id || 0), 0);
  return max + 1;
}

// ─── STATE ────────────────────────────────────────────────────────────────────
let tickets = loadTickets();
let activeTicketId = null;

// ─── NAVIGATION ───────────────────────────────────────────────────────────────
function showView(name) {
  document.querySelectorAll('.view').forEach(v => v.classList.remove('active'));
  document.querySelectorAll('.nav-btn').forEach(b => b.classList.remove('active'));

  const view = document.getElementById('view-' + name);
  if (view) view.classList.add('active');

  document.querySelectorAll(`[data-view="${name}"]`).forEach(b => b.classList.add('active'));

  if (name === 'dashboard') renderDashboard();
  if (name === 'tickets') renderTicketList();
}

document.querySelectorAll('[data-view]').forEach(btn => {
  btn.addEventListener('click', () => showView(btn.dataset.view));
});

// ─── HELPERS ──────────────────────────────────────────────────────────────────
const STATUS_LABEL   = { open:'Abierto', 'in-progress':'En Progreso', resolved:'Resuelto', closed:'Cerrado', reopened:'Reabierto' };
const PRIORITY_LABEL = { low:'Baja', medium:'Media', high:'Alta', critical:'Crítica' };

function statusBadge(status) {
  return `<span class="badge badge-${status}">${STATUS_LABEL[status] || status}</span>`;
}

function priorityBadge(priority) {
  return `<span class="badge badge-${priority}">${PRIORITY_LABEL[priority] || priority}</span>`;
}

function formatDate(iso) {
  return new Date(iso).toLocaleString('es-MX', { dateStyle: 'medium', timeStyle: 'short' });
}

function padId(n) { return '#' + String(n).padStart(4, '0'); }

function escHtml(str) {
  return String(str || '').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

function initials(name) {
  return String(name || '?').trim().split(' ').slice(0, 2).map(w => w[0]).join('').toUpperCase();
}

function avatarColor(name) {
  const colors = ['#2563eb','#7c3aed','#db2777','#059669','#d97706','#dc2626','#0891b2'];
  let hash = 0;
  for (const c of String(name || '')) hash = (hash << 5) - hash + c.charCodeAt(0);
  return colors[Math.abs(hash) % colors.length];
}

function toast(msg, type = 'success') {
  const el = document.getElementById('toast');
  el.textContent = msg;
  el.className = 'toast ' + type;
  el.hidden = false;
  clearTimeout(el._timer);
  el._timer = setTimeout(() => { el.hidden = true; }, 3000);
}

// ─── DASHBOARD ────────────────────────────────────────────────────────────────
function renderDashboard() {
  const t = tickets;
  document.getElementById('stat-total').textContent = t.length;
  document.getElementById('stat-open').textContent = t.filter(x => x.status === 'open').length;
  document.getElementById('stat-in-progress').textContent = t.filter(x => x.status === 'in-progress').length;
  document.getElementById('stat-resolved').textContent = t.filter(x => x.status === 'resolved' || x.status === 'closed').length;
  document.getElementById('stat-reopened').textContent = t.filter(x => x.status === 'reopened').length;

  renderRealtimeMetrics();
  renderCategoryChart();
  renderResponsablesChart();

  const container = document.getElementById('recent-tickets');
  const recent = [...t].sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt)).slice(0, 5);

  if (!recent.length) { container.innerHTML = emptyState('No hay tickets todavía.'); return; }
  container.innerHTML = recent.map(ticketCardHTML).join('');
  attachCardListeners(container);
}

function renderRealtimeMetrics() {
  const today = new Date().toDateString();
  const todayCount = tickets.filter(t => new Date(t.createdAt).toDateString() === today).length;

  const resolved = tickets.filter(t => (t.status === 'resolved' || t.status === 'closed') && t.updatedAt);
  let avgTime = '—';
  if (resolved.length) {
    const totalMs = resolved.reduce((sum, t) => sum + (new Date(t.updatedAt) - new Date(t.createdAt)), 0);
    const avgHours = Math.round(totalMs / resolved.length / 3600000);
    avgTime = avgHours < 24 ? avgHours + 'h' : Math.round(avgHours / 24) + 'd';
  }

  const rate = tickets.length
    ? Math.round(tickets.filter(t => t.status === 'resolved' || t.status === 'closed').length / tickets.length * 100)
    : 0;

  document.getElementById('rt-today').textContent = todayCount;
  document.getElementById('rt-avg-time').textContent = avgTime;
  document.getElementById('rt-rate').textContent = rate + '%';
  document.getElementById('rt-clock').textContent =
    new Date().toLocaleTimeString('es-MX', { hour: '2-digit', minute: '2-digit', second: '2-digit' });
}

function renderCategoryChart() {
  const container = document.getElementById('chart-category');
  const counts = {};
  tickets.forEach(t => { if (t.category) counts[t.category] = (counts[t.category] || 0) + 1; });

  const sorted = Object.entries(counts).sort((a, b) => b[1] - a[1]).slice(0, 10);
  if (!sorted.length) { container.innerHTML = '<div class="chart-empty">Sin datos aún.</div>'; return; }

  const max = sorted[0][1];
  container.innerHTML = sorted.map(([cat, count]) => {
    const pct = Math.max(4, Math.round(count / max * 100));
    return `
      <div class="bar-row">
        <div class="bar-label" title="${escHtml(cat)}">${escHtml(cat)}</div>
        <div class="bar-track"><div class="bar-fill" style="width:${pct}%"></div></div>
        <div class="bar-count">${count}</div>
      </div>`;
  }).join('');
}

function renderResponsablesChart() {
  const container = document.getElementById('chart-responsables');
  const data = {};
  tickets.forEach(t => {
    const name = (t.asset || '').trim() || 'Sin asignar';
    if (!data[name]) data[name] = { total: 0, resolved: 0, inProgress: 0 };
    data[name].total++;
    if (t.status === 'resolved' || t.status === 'closed') data[name].resolved++;
    else if (t.status === 'in-progress') data[name].inProgress++;
  });

  const rows = Object.entries(data).sort((a, b) => b[1].total - a[1].total);
  if (!rows.length) { container.innerHTML = '<div class="chart-empty">Sin datos aún.</div>'; return; }

  container.innerHTML = `
    <table class="perf-table">
      <thead>
        <tr>
          <th>Responsable</th>
          <th>Total</th>
          <th>Resueltos</th>
          <th>En Progreso</th>
          <th>Tasa</th>
        </tr>
      </thead>
      <tbody>
        ${rows.map(([name, d]) => {
          const rate = Math.round(d.resolved / d.total * 100);
          const color = rate >= 70 ? '#10b981' : rate >= 40 ? '#f59e0b' : '#ef4444';
          return `<tr>
            <td><div class="perf-name">
              <span class="comment-avatar" style="background:${avatarColor(name)}">${initials(name)}</span>
              ${escHtml(name)}
            </div></td>
            <td>${d.total}</td>
            <td>${d.resolved}</td>
            <td>${d.inProgress}</td>
            <td><span class="perf-rate" style="color:${color}">${rate}%</span></td>
          </tr>`;
        }).join('')}
      </tbody>
    </table>`;
}

// ─── REAL-TIME CLOCK ──────────────────────────────────────────────────────────
setInterval(() => {
  const el = document.getElementById('rt-clock');
  if (el) el.textContent = new Date().toLocaleTimeString('es-MX', { hour: '2-digit', minute: '2-digit', second: '2-digit' });
}, 1000);

// ─── TICKET LIST ──────────────────────────────────────────────────────────────
function renderTicketList() {
  const search   = document.getElementById('search-input').value.trim().toLowerCase();
  const status   = document.getElementById('filter-status').value;
  const priority = document.getElementById('filter-priority').value;
  const category = document.getElementById('filter-category').value;

  let filtered = [...tickets].sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt));

  if (search)   filtered = filtered.filter(t => t.subject.toLowerCase().includes(search) || t.name.toLowerCase().includes(search));
  if (status)   filtered = filtered.filter(t => t.status === status);
  if (priority) filtered = filtered.filter(t => t.priority === priority);
  if (category) filtered = filtered.filter(t => t.category === category);

  const container = document.getElementById('tickets-list');
  if (!filtered.length) {
    container.innerHTML = emptyState('No se encontraron tickets con los filtros seleccionados.');
    return;
  }
  container.innerHTML = filtered.map(ticketCardHTML).join('');
  attachCardListeners(container);
}

function ticketCardHTML(t) {
  const commentCount = (t.comments || []).length;
  const commentBadge = commentCount
    ? `<span class="ticket-comment-count"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M7.5 8.25h9m-9 3H12m-9.75 1.51c0 1.6 1.123 2.994 2.707 3.227 1.129.166 2.27.293 3.423.379.35.026.67.21.865.501L12 21l2.755-4.133a1.14 1.14 0 0 1 .865-.501 48.172 48.172 0 0 0 3.423-.379c1.584-.233 2.707-1.626 2.707-3.228V6.741c0-1.602-1.123-2.995-2.707-3.228A48.394 48.394 0 0 0 12 3c-2.392 0-4.744.175-7.043.513C3.373 3.746 2.25 5.14 2.25 6.741v6.018z"/></svg>${commentCount}</span>`
    : '';
  return `
    <div class="ticket-card priority-${t.priority}" data-id="${t.id}">
      <div class="ticket-id">${padId(t.id)}</div>
      <div class="ticket-main">
        <div class="ticket-subject">${escHtml(t.subject)}</div>
        <div class="ticket-meta">
          <span>${escHtml(t.name)}</span>
          <span>&bull;</span>
          <span>${escHtml(t.category)}</span>
          <span>&bull;</span>
          <span>${formatDate(t.createdAt)}</span>
          ${commentBadge ? `<span>&bull;</span>${commentBadge}` : ''}
        </div>
      </div>
      <div class="ticket-badges">
        ${statusBadge(t.status)}
        ${priorityBadge(t.priority)}
      </div>
    </div>`;
}

function attachCardListeners(container) {
  container.querySelectorAll('.ticket-card').forEach(card => {
    card.addEventListener('click', () => openModal(Number(card.dataset.id)));
  });
}

function emptyState(msg) {
  return `
    <div class="empty-state">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
        <path d="M19.5 14.25v-2.625a3.375 3.375 0 0 0-3.375-3.375h-1.5A1.125 1.125 0 0 1 13.5 7.125v-1.5a3.375 3.375 0 0 0-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 0 0-9-9z"/>
      </svg>
      <p>${msg}</p>
    </div>`;
}

// ─── FILTERS ──────────────────────────────────────────────────────────────────
['search-input','filter-status','filter-priority','filter-category'].forEach(id => {
  document.getElementById(id).addEventListener('input', renderTicketList);
});

// ─── MODAL TABS ───────────────────────────────────────────────────────────────
document.querySelectorAll('.modal-tab').forEach(tab => {
  tab.addEventListener('click', () => {
    document.querySelectorAll('.modal-tab').forEach(t => t.classList.remove('active'));
    tab.classList.add('active');
    const isComments = tab.dataset.tab === 'comments';
    document.getElementById('modal-body').style.display = isComments ? 'none' : '';
    document.getElementById('modal-comments').style.display = isComments ? '' : 'none';
  });
});

// ─── MODAL ────────────────────────────────────────────────────────────────────
function openModal(id) {
  const t = tickets.find(x => x.id === id);
  if (!t) return;
  activeTicketId = id;

  // reset to details tab
  document.querySelectorAll('.modal-tab').forEach(tab => tab.classList.remove('active'));
  document.querySelector('[data-tab="details"]').classList.add('active');
  document.getElementById('modal-body').style.display = '';
  document.getElementById('modal-comments').style.display = 'none';

  document.getElementById('modal-ticket-id').textContent = padId(t.id);
  document.getElementById('modal-title').textContent = escHtml(t.subject);
  document.getElementById('modal-status').value = t.status;
  document.getElementById('modal-responsable').value = t.asset || '';

  const commentCount = (t.comments || []).length;
  const countEl = document.getElementById('comment-count');
  countEl.textContent = commentCount;
  countEl.dataset.zero = commentCount === 0 ? 'true' : 'false';

  document.getElementById('modal-body').innerHTML = `
    <div class="detail-grid">
      <div class="detail-item"><label>Solicitante</label><span>${escHtml(t.name)}</span></div>
      <div class="detail-item"><label>Correo</label><span>${escHtml(t.email)}</span></div>
      <div class="detail-item"><label>Teléfono</label><span>${escHtml(t.phone || '—')}</span></div>
      <div class="detail-item"><label>Sub Área</label><span>${escHtml(t.category)}</span></div>
      <div class="detail-item"><label>Prioridad</label><span>${priorityBadge(t.priority)}</span></div>
      <div class="detail-item"><label>Área</label><span>${escHtml(t.reportType ? (t.reportType === 'desarrollo' ? 'Desarrollo' : 'Infraestructura') : '—')}</span></div>
      <div class="detail-item"><label>Estado</label><span>${statusBadge(t.status)}</span></div>
      <div class="detail-item"><label>Responsable</label><span>${escHtml(t.asset || '—')}</span></div>
      <div class="detail-item"><label>Fecha de creación</label><span>${formatDate(t.createdAt)}</span></div>
      ${t.updatedAt ? `<div class="detail-item"><label>Última actualización</label><span>${formatDate(t.updatedAt)}</span></div>` : ''}
    </div>
    <div style="margin-bottom:.5rem;font-size:.75rem;color:var(--text-muted);text-transform:uppercase;letter-spacing:.06em;font-weight:600">Descripción</div>
    <div class="detail-description">${escHtml(t.description)}</div>
    ${t.attachments && t.attachments.length ? `
    <div style="margin-top:1rem;margin-bottom:.5rem;font-size:.75rem;color:var(--text-muted);text-transform:uppercase;letter-spacing:.06em;font-weight:600">Adjuntos</div>
    <div class="attachments-preview" style="margin-bottom:0">
      ${t.attachments.map(name => `
        <div class="attach-item">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18.375 12.739l-7.693 7.693a4.5 4.5 0 0 1-6.364-6.364l10.94-10.94A3 3 0 1 1 19.5 7.372L8.552 18.32m.009-.01-.01.01m5.699-9.941-7.81 7.81a1.5 1.5 0 0 0 2.112 2.13"/></svg>
          <span class="attach-name" title="${escHtml(name)}">${escHtml(name)}</span>
        </div>`).join('')}
    </div>` : ''}`;

  renderComments(t);
  document.getElementById('ticket-modal').hidden = false;
}

function closeModal() {
  document.getElementById('ticket-modal').hidden = true;
  activeTicketId = null;
}

document.getElementById('btn-modal-close').addEventListener('click', closeModal);
document.getElementById('ticket-modal').addEventListener('click', e => {
  if (e.target === e.currentTarget) closeModal();
});

document.getElementById('btn-update-status').addEventListener('click', () => {
  const newStatus = document.getElementById('modal-status').value;
  const idx = tickets.findIndex(t => t.id === activeTicketId);
  if (idx === -1) return;
  tickets[idx].status = newStatus;
  tickets[idx].updatedAt = new Date().toISOString();
  saveTickets(tickets);
  closeModal();
  renderDashboard();
  renderTicketList();
  toast('Estado actualizado correctamente.');
});

document.getElementById('btn-update-responsable').addEventListener('click', () => {
  const newAsset = document.getElementById('modal-responsable').value.trim();
  const idx = tickets.findIndex(t => t.id === activeTicketId);
  if (idx === -1) return;
  tickets[idx].asset = newAsset;
  tickets[idx].updatedAt = new Date().toISOString();
  saveTickets(tickets);
  closeModal();
  renderDashboard();
  renderTicketList();
  toast('Responsable actualizado correctamente.');
});

document.getElementById('btn-delete-ticket').addEventListener('click', () => {
  if (!confirm('¿Eliminar este ticket? Esta acción no se puede deshacer.')) return;
  tickets = tickets.filter(t => t.id !== activeTicketId);
  saveTickets(tickets);
  closeModal();
  renderDashboard();
  renderTicketList();
  toast('Ticket eliminado.');
});

// ─── COMMENTS ─────────────────────────────────────────────────────────────────
function renderComments(t) {
  const comments = t.comments || [];
  const list = document.getElementById('comments-list');

  if (!comments.length) {
    list.innerHTML = `
      <div class="empty-comments">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="40" height="40">
          <path d="M7.5 8.25h9m-9 3H12m-9.75 1.51c0 1.6 1.123 2.994 2.707 3.227 1.129.166 2.27.293 3.423.379.35.026.67.21.865.501L12 21l2.755-4.133a1.14 1.14 0 0 1 .865-.501 48.172 48.172 0 0 0 3.423-.379c1.584-.233 2.707-1.626 2.707-3.228V6.741c0-1.602-1.123-2.995-2.707-3.228A48.394 48.394 0 0 0 12 3c-2.392 0-4.744.175-7.043.513C3.373 3.746 2.25 5.14 2.25 6.741v6.018z"/>
        </svg>
        Aún no hay comentarios. ¡Sé el primero en agregar uno!
      </div>`;
    return;
  }

  list.innerHTML = comments.map(c => `
    <div class="comment-item ${c.internal ? 'internal' : ''}">
      ${c.internal ? `<div class="comment-internal-badge">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="11" height="11"><path d="M16.5 10.5V6.75a4.5 4.5 0 1 0-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 0 0 2.25-2.25v-6.75a2.25 2.25 0 0 0-2.25-2.25H6.75a2.25 2.25 0 0 0-2.25 2.25v6.75a2.25 2.25 0 0 0 2.25 2.25z"/></svg>
        Nota interna
      </div>` : ''}
      <div class="comment-meta">
        <span class="comment-author-name">
          <span class="comment-avatar" style="background:${avatarColor(c.author)}">${initials(c.author)}</span>
          ${escHtml(c.author)}
        </span>
        <span class="comment-date">${formatDate(c.createdAt)}</span>
      </div>
      <div class="comment-text">${escHtml(c.text)}</div>
    </div>`).join('');
}

document.getElementById('btn-add-comment').addEventListener('click', () => {
  const author = document.getElementById('comment-author').value.trim();
  const text   = document.getElementById('comment-text').value.trim();
  const internal = document.getElementById('comment-internal').checked;

  if (!author) { toast('Escribe tu nombre para comentar.', 'error'); return; }
  if (!text)   { toast('El comentario no puede estar vacío.', 'error'); return; }

  const idx = tickets.findIndex(t => t.id === activeTicketId);
  if (idx === -1) return;

  if (!tickets[idx].comments) tickets[idx].comments = [];
  tickets[idx].comments.push({
    id: Date.now(),
    author,
    text,
    internal,
    createdAt: new Date().toISOString(),
  });
  tickets[idx].updatedAt = new Date().toISOString();
  saveTickets(tickets);

  document.getElementById('comment-text').value = '';
  document.getElementById('comment-internal').checked = false;

  const countEl = document.getElementById('comment-count');
  const newCount = tickets[idx].comments.length;
  countEl.textContent = newCount;
  countEl.dataset.zero = 'false';

  renderComments(tickets[idx]);
  renderTicketList();
  renderDashboard();
  toast('Comentario publicado.');
});

// ─── ATTACHMENTS PREVIEW ──────────────────────────────────────────────────────
const fileInput = document.getElementById('req-attachments');
const previewContainer = document.getElementById('attachments-preview');

fileInput.addEventListener('change', () => {
  previewContainer.innerHTML = '';
  Array.from(fileInput.files).forEach(file => {
    const item = document.createElement('div');
    item.className = 'attach-item';
    item.innerHTML = `
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M18.375 12.739l-7.693 7.693a4.5 4.5 0 0 1-6.364-6.364l10.94-10.94A3 3 0 1 1 19.5 7.372L8.552 18.32m.009-.01-.01.01m5.699-9.941-7.81 7.81a1.5 1.5 0 0 0 2.112 2.13"/>
      </svg>
      <span class="attach-name" title="${escHtml(file.name)}">${escHtml(file.name)}</span>`;
    previewContainer.appendChild(item);
  });
});

// ─── FORM ─────────────────────────────────────────────────────────────────────
const form = document.getElementById('ticket-form');

function validate() {
  const fields = [
    { id: 'req-name',        msg: 'El nombre es requerido.' },
    { id: 'req-email',       msg: 'El correo electrónico es requerido.', type: 'email' },
    { id: 'req-category',    msg: 'Selecciona una Sub Área.' },
    { id: 'req-priority',    msg: 'Selecciona una prioridad.' },
    { id: 'req-report-type', msg: 'Selecciona un Área.' },
    { id: 'req-subject',     msg: 'El asunto es requerido.' },
    { id: 'req-description', msg: 'La descripción es requerida.' },
  ];

  let valid = true;
  fields.forEach(f => {
    const el = document.getElementById(f.id);
    const errEl = el.nextElementSibling;
    const val = el.value.trim();
    let err = '';

    if (!val) {
      err = f.msg;
    } else if (f.type === 'email' && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(val)) {
      err = 'Ingresa un correo válido.';
    }

    el.classList.toggle('invalid', !!err);
    if (errEl && errEl.classList.contains('field-error')) errEl.textContent = err;
    if (err) valid = false;
  });

  return valid;
}

form.addEventListener('submit', e => {
  e.preventDefault();
  if (!validate()) return;

  const ticket = {
    id:          nextId(tickets),
    status:      'open',
    createdAt:   new Date().toISOString(),
    comments:    [],
    name:        document.getElementById('req-name').value.trim(),
    email:       document.getElementById('req-email').value.trim(),
    phone:       document.getElementById('req-phone').value.trim(),
    category:    document.getElementById('req-category').value,
    priority:    document.getElementById('req-priority').value,
    reportType:  document.getElementById('req-report-type').value,
    subject:     document.getElementById('req-subject').value.trim(),
    description: document.getElementById('req-description').value.trim(),
    asset:       document.getElementById('req-asset').value.trim(),
    attachments: Array.from(document.getElementById('req-attachments').files).map(f => f.name),
  };

  tickets.push(ticket);
  saveTickets(tickets);
  form.reset();
  document.getElementById('attachments-preview').innerHTML = '';
  form.querySelectorAll('.invalid').forEach(el => el.classList.remove('invalid'));
  form.querySelectorAll('.field-error').forEach(el => el.textContent = '');

  toast(`Ticket ${padId(ticket.id)} creado exitosamente.`);
  showView('tickets');
});

document.getElementById('btn-clear').addEventListener('click', () => {
  form.reset();
  form.querySelectorAll('.invalid').forEach(el => el.classList.remove('invalid'));
  form.querySelectorAll('.field-error').forEach(el => el.textContent = '');
  document.getElementById('attachments-preview').innerHTML = '';
});

// ─── SEED DATA (only if empty) ────────────────────────────────────────────────
if (!tickets.length) {
  const seed = [
    { name:'María López',   email:'mlopez@empresa.com',  phone:'Ext. 201', category:'ERP Encontrol',      priority:'high',     reportType:'desarrollo',     subject:'Excel no abre archivos .xlsx',          description:'Al intentar abrir archivos Excel recibo el error "El formato del archivo no es válido". Ocurre en todos los archivos xlsx.', asset:'Pedro Sánchez', status:'open',        comments:[] },
    { name:'Carlos Ruiz',   email:'cruiz@empresa.com',   phone:'Ext. 105', category:'Internet',           priority:'critical', reportType:'infraestructura', subject:'Sin acceso a internet desde la mañana', description:'Desde las 8 am no tengo conexión a internet. Otros compañeros del piso 3 tienen el mismo problema.', asset:'', status:'in-progress', comments:[{ id:1, author:'Soporte TI', text:'Revisando el switch del piso 3. Parece que hay un cable dañado.', internal:false, createdAt: new Date(Date.now()-3600000).toISOString() }] },
    { name:'Ana Torres',    email:'atorres@empresa.com', phone:'Ext. 310', category:'CRM RH',             priority:'medium',   reportType:'desarrollo',     subject:'Olvidé contraseña del sistema de nómina', description:'No recuerdo la contraseña y el enlace de recuperación no llega a mi correo.', asset:'', status:'resolved',    comments:[] },
    { name:'Pedro Sánchez', email:'psanchez@empresa.com',phone:'Ext. 400', category:'Equipo de Computo',  priority:'low',      reportType:'infraestructura', subject:'Teclado con teclas pegadas',            description:'Varias teclas del teclado no responden correctamente, especialmente la barra espaciadora.', asset:'', status:'open',        comments:[] },
  ];

  const now = new Date();
  seed.forEach((s, i) => {
    const d = new Date(now);
    d.setDate(d.getDate() - i);
    tickets.push({ id: i + 1, createdAt: d.toISOString(), ...s });
  });
  saveTickets(tickets);
}

// ─── INIT ─────────────────────────────────────────────────────────────────────
showView('dashboard');