export const STATUS_LABEL = {
  open: 'Abierto',
  'in-progress': 'En Progreso',
  resolved: 'Resuelto',
  closed: 'Cerrado',
  reopened: 'Reabierto',
};

export const PRIORITY_LABEL = {
  low: 'Baja',
  medium: 'Media',
  high: 'Alta',
  critical: 'Crítica',
};

export const IMPACT_LABEL = {
  low:    'Bajo (solo a mí)',
  medium: 'Medio (mi equipo / área)',
  high:   'Alto (varias áreas o todo el negocio)',
};

export const URGENCY_LABEL = {
  low:    'Baja (puede esperar días)',
  medium: 'Media (esta semana)',
  high:   'Alta (bloquea trabajo ahora)',
};

// Matriz ITIL 3×3 — refleja exactamente fn_compute_priority en la BD.
// Si cambia acá, cambiar también en supabase/migrations/.../itil_priority_sla.sql
export function computePriority(impact, urgency) {
  if (!impact || !urgency) return null;
  const matrix = {
    high:   { high: 'critical', medium: 'high',   low: 'medium' },
    medium: { high: 'high',     medium: 'medium', low: 'low'    },
    low:    { high: 'medium',   medium: 'low',    low: 'low'    },
  };
  return matrix[impact]?.[urgency] || null;
}

// Mapeo inverso priority → (impact, urgency) usado cuando el usuario elige
// la prioridad directamente y necesitamos llenar las columnas NOT NULL en BD.
// Coincide con el backfill de la migración 20260504100000_itil_priority_sla.sql.
export function priorityToImpactUrgency(priority) {
  switch (priority) {
    case 'critical': return { impact: 'high',   urgency: 'high'   };
    case 'high':     return { impact: 'high',   urgency: 'medium' };
    case 'medium':   return { impact: 'medium', urgency: 'medium' };
    case 'low':      return { impact: 'low',    urgency: 'low'    };
    default:         return { impact: null,     urgency: null     };
  }
}

export function formatDate(iso) {
  return new Date(iso).toLocaleString('es-MX', { dateStyle: 'medium', timeStyle: 'short' });
}

// Devuelve el estado de SLA más relevante para mostrar en una card/lista.
// Prioriza el SLA de resolución sobre el de respuesta cuando ambos están activos.
//   { kind: 'resolution'|'response', state: 'ok'|'warning'|'breached'|'met', remainingMs, label }
export function getSlaStatus(ticket, now = Date.now()) {
  if (!ticket) return null;
  const closedStatuses = new Set(['resolved', 'closed']);
  const isClosed = closedStatuses.has(ticket.status);

  const resolveDue = ticket.slaResolveDueAt ? new Date(ticket.slaResolveDueAt).getTime() : null;
  const respDue    = ticket.slaResponseDueAt ? new Date(ticket.slaResponseDueAt).getTime() : null;

  // Caso 1: ticket cerrado — informamos cumplimiento histórico
  if (isClosed) {
    const resolvedAt = ticket.resolvedAt ? new Date(ticket.resolvedAt).getTime() : null;
    if (resolveDue && resolvedAt) {
      return {
        kind: 'resolution',
        state: resolvedAt <= resolveDue ? 'met' : 'breached',
        remainingMs: resolveDue - resolvedAt,
        label: resolvedAt <= resolveDue ? 'Resuelto a tiempo' : 'Resolución vencida',
      };
    }
    return null;
  }

  // Caso 2: ticket abierto sin primera respuesta y SLA de respuesta vigente
  if (!ticket.firstResponseAt && respDue) {
    return buildSlaStatus('response', respDue, now, ticket.slaResponseBreached, 'Respuesta');
  }

  // Caso 3: ticket abierto, ya respondido — vigilamos resolución
  if (resolveDue) {
    return buildSlaStatus('resolution', resolveDue, now, ticket.slaResolveBreached, 'Resolución');
  }

  return null;
}

function buildSlaStatus(kind, dueMs, now, breachedFlag, prefix) {
  const remainingMs = dueMs - now;
  if (breachedFlag || remainingMs < 0) {
    return { kind, state: 'breached', remainingMs, label: `${prefix} vencida` };
  }
  // Estimación rápida: si quedan menos de 60 min o menos del 25% del total razonable
  const oneHour = 60 * 60 * 1000;
  const state = remainingMs < oneHour ? 'warning' : 'ok';
  return { kind, state, remainingMs, label: `${prefix}: ${formatDuration(remainingMs)}` };
}

export function formatDuration(ms) {
  const abs = Math.abs(ms);
  const mins = Math.round(abs / 60000);
  if (mins < 60) return `${mins} min`;
  const hours = Math.floor(mins / 60);
  const restMin = mins % 60;
  if (hours < 24) return restMin ? `${hours}h ${restMin}m` : `${hours}h`;
  const days = Math.floor(hours / 24);
  const restH = hours % 24;
  return restH ? `${days}d ${restH}h` : `${days}d`;
}

export function padId(n) {
  return '#' + String(n).padStart(4, '0');
}

export function initials(name) {
  return String(name || '?').trim().split(' ').slice(0, 2).map(w => w[0]).join('').toUpperCase();
}

export function avatarColor(name) {
  const colors = ['#2563eb', '#7c3aed', '#db2777', '#059669', '#d97706', '#dc2626', '#0891b2'];
  let hash = 0;
  for (const c of String(name || '')) hash = (hash << 5) - hash + c.charCodeAt(0);
  return colors[Math.abs(hash) % colors.length];
}

export const RESPONSABLES = [
  'Brayan Guadalupe Zul Davila',
  'Humberto Alejandro Muñoz Peña',
  'Yasser Miguel Perez Palacio',
  'Ruben Rodriguez Arguijo',
  'Kevin Alejandro Hernandez Campillo',
  'Sonia Teresa Satriano Laguzzi',
  'Moises Velazquez Perez',
  'Max Alexander de Luna Flores',
  'Pedro Humberto Zuñiga Candelaria',
];

export const CATEGORIES = [
  'Equipo de Computo', 'Celulares', 'Impresoras', 'Internet',
  'ERP Encontrol', 'CCTV', 'CRM Ventas Anterior',
  'Equipo de Reconocimiento Facial', 'Red Obra', 'Red Comercial',
  'Red Urba', 'Red Proyectos', 'Red Almacen', 'Red Rekognition',
  'ASPEL Intermarket', 'CRM RH', 'CRM RH Administrativo',
  'Nomina Plus', 'BI', 'Red Central',
];

const SEED = [
  { name: 'María López',   email: 'mlopez@empresa.com',   phone: 'Ext. 201', category: 'ERP Encontrol',     priority: 'high',     reportType: 'desarrollo',     subject: 'Excel no abre archivos .xlsx',           description: 'Al intentar abrir archivos Excel recibo el error "El formato del archivo no es válido". Ocurre en todos los archivos xlsx.', asset: 'Pedro Humberto Zuñiga Candelaria', status: 'open',        comments: [] },
  { name: 'Carlos Ruiz',   email: 'cruiz@empresa.com',    phone: 'Ext. 105', category: 'Internet',          priority: 'critical', reportType: 'infraestructura', subject: 'Sin acceso a internet desde la mañana',  description: 'Desde las 8 am no tengo conexión. Otros compañeros del piso 3 tienen el mismo problema.', asset: 'Humberto Alejandro Muñoz Peña', status: 'in-progress', comments: [{ id: 1, author: 'Soporte TI', text: 'Revisando el switch del piso 3. Parece que hay un cable dañado.', internal: false, createdAt: new Date(Date.now() - 3600000).toISOString() }] },
  { name: 'Ana Torres',    email: 'atorres@empresa.com',  phone: 'Ext. 310', category: 'CRM RH',            priority: 'medium',   reportType: 'desarrollo',     subject: 'Olvidé contraseña del sistema de nómina', description: 'No recuerdo la contraseña y el enlace de recuperación no llega a mi correo.', asset: 'Sonia Teresa Satriano Laguzzi', status: 'resolved',    comments: [] },
  { name: 'Pedro Sánchez', email: 'psanchez@empresa.com', phone: 'Ext. 400', category: 'Equipo de Computo', priority: 'low',      reportType: 'infraestructura', subject: 'Teclado con teclas pegadas',             description: 'Varias teclas del teclado no responden correctamente, especialmente la barra espaciadora.', asset: '', status: 'open', comments: [] },
];

export function getInitialTickets() {
  try {
    const stored = JSON.parse(localStorage.getItem('helpdesk_tickets'));
    if (stored && stored.length) return stored;
  } catch {}
  const now = new Date();
  return SEED.map((s, i) => {
    const d = new Date(now);
    d.setDate(d.getDate() - i);
    return { id: i + 1, createdAt: d.toISOString(), ...s };
  });
}
