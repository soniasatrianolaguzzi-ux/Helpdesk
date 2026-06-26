import { useState } from 'react';
import { createPortal } from 'react-dom';
import { X, Lock, MessageSquare, Trash2, ShieldCheck, Download, Paperclip, FileText, Image as ImageIcon } from 'lucide-react';
import { StatusBadge, PriorityBadge, SlaBadge } from './Badge';
import { padId, formatDate, initials, avatarColor, getSlaStatus } from '../utils/helpers';

const STATUS_OPTIONS = [
  { value: 'open',        label: 'Abierto' },
  { value: 'in-progress', label: 'En Progreso' },
  { value: 'resolved',    label: 'Resuelto' },
  { value: 'closed',      label: 'Cerrado' },
  { value: 'reopened',    label: 'Reabierto' },
];

const PRIORITY_OPTIONS = [
  { value: 'low',      label: 'Baja' },
  { value: 'medium',   label: 'Media' },
  { value: 'high',     label: 'Alta' },
  { value: 'critical', label: 'Crítica' },
];

const inputCls = 'border border-slate-200 rounded-lg px-3 py-2 text-sm w-full focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10 bg-white transition-colors';

function formatFileSize(bytes) {
  if (!bytes) return '';
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}

function getFileIcon(mimeType) {
  if (mimeType?.startsWith('image/')) return ImageIcon;
  return FileText;
}

function renderTextWithMentions(text) {
  if (!text) return null;
  const mentionRegex = /(@[a-zA-ZáéíóúÁÉÍÓÚñÑ][a-zA-ZáéíóúÁÉÍÓÚñÑ0-9._-]+)/g;
  const parts = text.split(mentionRegex);
  
  return parts.map((part, i) => {
    if (part.startsWith('@')) {
      return (
        <span key={i} className="bg-blue-100 text-blue-700 font-semibold px-1 py-0.5 rounded">
          {part}
        </span>
      );
    }
    return <span key={i}>{part}</span>;
  });
}

export function TicketModal({
  ticket, userRole, responsables = [],
  onClose, onUpdateStatus, onUpdateResponsable, onUpdatePriority, onDelete, onAddComment,
  getAttachmentUrl, deleteAttachment,
}) {
  const [tab,             setTab]             = useState('details');
  const [status,          setStatus]          = useState(ticket.status);
  const [priority,        setPriority]        = useState(ticket.priority);
  const [assignedTo,      setAssignedTo]      = useState(ticket.assigned_to || '');
  const [commentAuthor,   setCommentAuthor]   = useState('');
  const [commentText,     setCommentText]     = useState('');
  const [commentInternal, setCommentInternal] = useState(false);
  const [downloadingId,   setDownloadingId]   = useState(null);

  const isAdmin  = userRole === 'admin';
  const isResponsable = userRole === 'tecnico' || userRole === 'senior';
  // 🆕 Tanto admin como responsables pueden gestionar (estado, reasignar, comentar como interno)
  const canManage = isAdmin || isResponsable;
  // 🔒 Ticket cerrado: no se permite reasignar, reabrir ni comentar (cierre definitivo)
  const isClosed = ticket.status === 'closed';
  const comments = ticket.comments || [];
  const attachments = ticket.attachments || [];

  // Filtrar responsables según el área del ticket
  const filteredResponsables = responsables
    .filter(r => {
      if (r.role === 'admin') return true;
      if (ticket.reportType === 'infraestructura') return r.role === 'tecnico';
      if (ticket.reportType === 'desarrollo') return r.role === 'senior';
      return false;
    })
    .sort((a, b) => {
      if (a.role === 'admin' && b.role !== 'admin') return -1;
      if (a.role !== 'admin' && b.role === 'admin') return 1;
      return a.name.localeCompare(b.name);
    });

  const handleAddComment = () => {
    if (isClosed) return;
    if (!commentAuthor.trim() || !commentText.trim()) return;
    onAddComment({ author: commentAuthor.trim(), text: commentText.trim(), internal: commentInternal });
    setCommentText('');
    setCommentInternal(false);
  };

  const handleDownload = async (attachment) => {
    if (!getAttachmentUrl) {
      alert('La descarga no está disponible.');
      return;
    }
    setDownloadingId(attachment.id);
    try {
      const url = await getAttachmentUrl(attachment.storagePath);
      if (url) {
        window.open(url, '_blank');
      } else {
        alert('No se pudo obtener el archivo. Intenta de nuevo.');
      }
    } finally {
      setDownloadingId(null);
    }
  };

  const handleDeleteAttachment = async (attachment) => {
    if (!confirm(`¿Eliminar el archivo "${attachment.name}"? Esta acción no se puede deshacer.`)) return;
    if (deleteAttachment) {
      await deleteAttachment(attachment.id, attachment.storagePath);
    }
  };

  const sla = getSlaStatus(ticket);

  const details = [
    ['Solicitante',       ticket.name],
    ['Correo',            ticket.email],
    ['Teléfono',          ticket.phone || '—'],
    ['Sub Área',          ticket.category],
    ['Prioridad',         <PriorityBadge priority={ticket.priority} />],
    ['Área',              ticket.reportType === 'desarrollo' ? 'Desarrollo' : ticket.reportType === 'infraestructura' ? 'Infraestructura' : '—'],
    ['Estado',            <StatusBadge status={ticket.status} />],
    ['Responsable',       ticket.asset || '—'],
    ['Fecha de creación', formatDate(ticket.createdAt)],
    ...(ticket.updatedAt ? [['Última actualización', formatDate(ticket.updatedAt)]] : []),
  ];

  return createPortal(
    <div
      className="fixed inset-0 bg-slate-900/50 backdrop-blur-sm flex items-center justify-center z-50 p-4"
      onClick={e => e.target === e.currentTarget && onClose()}
    >
      <div className="bg-white rounded-2xl w-full max-w-2xl max-h-[90vh] flex flex-col shadow-2xl animate-modal-in">

        <div className="flex items-start justify-between px-6 pt-5 gap-4">
          <div className="min-w-0">
            <span className="text-xs font-bold text-blue-600 font-mono uppercase tracking-wider">
              {padId(ticket.id)}
            </span>
            <h2 className="text-base font-bold mt-0.5 leading-tight">{ticket.subject}</h2>
          </div>
          <button
            onClick={onClose}
            className="flex-shrink-0 bg-slate-100 hover:bg-slate-200 text-slate-500 hover:text-slate-800 rounded-lg p-1.5 transition-colors"
          >
            <X size={18} />
          </button>
        </div>

        <div className="flex px-6 mt-3 border-b border-slate-200">
          {[
            { id: 'details',  label: 'Detalles' },
            { id: 'comments', label: 'Comentarios', count: comments.length },
          ].map(t => (
            <button
              key={t.id}
              onClick={() => setTab(t.id)}
              className={`flex items-center gap-1.5 px-4 py-2.5 text-sm font-medium border-b-2 -mb-px transition-colors ${
                tab === t.id
                  ? 'border-blue-600 text-blue-600 font-semibold'
                  : 'border-transparent text-slate-500 hover:text-slate-700'
              }`}
            >
              {t.label}
              {t.count !== undefined && (
                <span className={`text-[0.6rem] font-bold px-1.5 py-0.5 rounded-full ${
                  t.count > 0 ? 'bg-blue-600 text-white' : 'bg-slate-200 text-slate-500'
                }`}>
                  {t.count}
                </span>
              )}
            </button>
          ))}
        </div>

        <div className="flex-1 overflow-y-auto px-6 py-5">
          {tab === 'details' ? (
            <>
              <div className="grid grid-cols-2 gap-x-6 gap-y-3 bg-slate-50 rounded-xl p-4 mb-5 max-[500px]:grid-cols-1">
                {details.map(([label, value]) => (
                  <div key={label}>
                    <span className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold block mb-0.5">
                      {label}
                    </span>
                    <span className="text-sm font-medium">{value}</span>
                  </div>
                ))}
              </div>
              {(ticket.slaResponseDueAt || ticket.slaResolveDueAt) && (
                <div className="mb-5 border border-slate-200 rounded-xl p-4">
                  <div className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold mb-2 flex items-center gap-2">
                    SLA
                    {sla && <SlaBadge sla={sla} />}
                  </div>
                  <div className="grid grid-cols-2 gap-x-6 gap-y-2 text-sm max-[500px]:grid-cols-1">
                    <div>
                      <span className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold block mb-0.5">
                        Respuesta debida
                      </span>
                      <span className="font-medium">
                        {ticket.slaResponseDueAt ? formatDate(ticket.slaResponseDueAt) : '—'}
                        {ticket.firstResponseAt && (
                          <span className="ml-2 text-xs text-emerald-700">
                            ✅ {formatDate(ticket.firstResponseAt)}
                          </span>
                        )}
                        {!ticket.firstResponseAt && ticket.slaResponseBreached && (
                          <span className="ml-2 text-xs text-red-700">⚠️ vencida</span>
                        )}
                      </span>
                    </div>
                    <div>
                      <span className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold block mb-0.5">
                        Resolución debida
                      </span>
                      <span className="font-medium">
                        {ticket.slaResolveDueAt ? formatDate(ticket.slaResolveDueAt) : '—'}
                        {ticket.resolvedAt && (
                          <span className="ml-2 text-xs text-emerald-700">
                            ✅ {formatDate(ticket.resolvedAt)}
                          </span>
                        )}
                        {!ticket.resolvedAt && ticket.slaResolveBreached && (
                          <span className="ml-2 text-xs text-red-700">⚠️ vencida</span>
                        )}
                      </span>
                    </div>
                  </div>
                </div>
              )}
              <div className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold mb-2">Descripción</div>
              <div className="bg-slate-50 border border-slate-200 rounded-xl px-4 py-3 text-sm leading-relaxed whitespace-pre-wrap">
                {ticket.description}
              </div>
              {attachments.length > 0 && (
                <div className="mt-4">
                  <div className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold mb-2 flex items-center gap-1.5">
                    <Paperclip size={12} />
                    Adjuntos ({attachments.length})
                  </div>
                  <div className="flex flex-col gap-2">
                    {attachments.map(att => {
                      const Icon = getFileIcon(att.mimeType);
                      const isDownloading = downloadingId === att.id;
                      return (
                        <div
                          key={att.id}
                          className="flex items-center justify-between bg-slate-50 border border-slate-200 rounded-lg px-3 py-2 hover:bg-slate-100 transition-colors"
                        >
                          <div className="flex items-center gap-2 min-w-0 flex-1">
                            <Icon size={16} className="text-slate-500 flex-shrink-0" />
                            <span className="text-sm font-medium truncate">{att.name}</span>
                            {att.size > 0 && (
                              <span className="text-xs text-slate-400 flex-shrink-0">
                                ({formatFileSize(att.size)})
                              </span>
                            )}
                          </div>
                          <div className="flex items-center gap-1 flex-shrink-0">
                            <button
                              onClick={() => handleDownload(att)}
                              disabled={isDownloading}
                              className="flex items-center gap-1 bg-blue-600 hover:bg-blue-700 disabled:bg-blue-300 text-white px-2.5 py-1 rounded-md text-xs font-semibold transition-colors"
                              title="Descargar"
                            >
                              <Download size={12} />
                              {isDownloading ? 'Cargando...' : 'Ver'}
                            </button>
                            {isAdmin && (
                              <button
                                onClick={() => handleDeleteAttachment(att)}
                                className="text-red-500 hover:text-red-700 hover:bg-red-50 p-1.5 rounded-md transition-colors"
                                title="Eliminar archivo"
                              >
                                <Trash2 size={12} />
                              </button>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                </div>
              )}
            </>
          ) : (
            <>
              {comments.length === 0 ? (
                <div className="text-center text-slate-400 py-8">
                  <MessageSquare size={36} className="mx-auto mb-2 opacity-25" />
                  <p className="text-sm">Aún no hay comentarios.</p>
                </div>
              ) : (
                <div className="flex flex-col gap-3 mb-4">
                  {comments.map(c => (
                    <div
                      key={c.id}
                      className={`rounded-xl p-3.5 border ${c.internal ? 'bg-amber-50 border-amber-200' : 'bg-slate-50 border-slate-200'}`}
                    >
                      {c.internal && (
                        <span className="inline-flex items-center gap-1 text-[0.65rem] font-bold text-amber-700 bg-amber-100 px-2 py-0.5 rounded-full uppercase tracking-wider mb-2">
                          <Lock size={9} /> Nota interna
                        </span>
                      )}
                      <div className="flex items-center justify-between mb-1.5 gap-2">
                        <div className="flex items-center gap-2">
                          <span
                            className="inline-flex items-center justify-center w-6 h-6 rounded-full text-[0.6rem] font-bold text-white flex-shrink-0"
                            style={{ background: avatarColor(c.author) }}
                          >
                            {initials(c.author)}
                          </span>
                          <span className="text-sm font-bold">{c.author}</span>
                        </div>
                        <span className="text-xs text-slate-400 flex-shrink-0">{formatDate(c.createdAt)}</span>
                      </div>
                      <p className="text-sm text-slate-700 whitespace-pre-wrap leading-relaxed">
                        {renderTextWithMentions(c.text)}
                      </p>
                    </div>
                  ))}
                </div>
              )}

              {isClosed ? (
                <div className="bg-slate-100 border border-slate-200 rounded-xl p-4 text-sm text-slate-500 flex items-center gap-2">
                  <Lock size={14} className="text-slate-400 flex-shrink-0" />
                  Este ticket está cerrado. No se pueden agregar comentarios.
                </div>
              ) : (
              <div className="bg-white border border-slate-200 rounded-xl p-4">
                <div className="text-[0.67rem] text-slate-400 uppercase tracking-wider font-semibold mb-3 flex items-center gap-1.5">
                  <MessageSquare size={12} /> Agregar comentario
                </div>
                <input
                  className={inputCls + ' mb-2'}
                  placeholder="Tu nombre"
                  value={commentAuthor}
                  onChange={e => setCommentAuthor(e.target.value)}
                />
                <textarea
                  className={inputCls + ' resize-y min-h-[70px] mb-2'}
                  placeholder="Escribe un comentario. Tip: usa @nombre para mencionar a alguien"
                  value={commentText}
                  onChange={e => setCommentText(e.target.value)}
                />
                <div className="text-[0.65rem] text-slate-400 mb-2 flex items-center gap-1">
                  💡 Menciona a alguien con <code className="bg-slate-100 px-1 rounded font-mono">@nombre</code> y le llegará una notificación.
                </div>
                <div className="flex items-center justify-between gap-2 flex-wrap">
                  {/* 🆕 Checkbox de nota interna disponible para admin Y responsables */}
                  {canManage && (
                    <label className="flex items-center gap-2 text-sm text-slate-500 cursor-pointer select-none">
                      <input
                        type="checkbox"
                        className="w-auto cursor-pointer"
                        checked={commentInternal}
                        onChange={e => setCommentInternal(e.target.checked)}
                      />
                      <span className="flex items-center gap-1">
                        <Lock size={11} className="text-amber-600" />
                        Nota interna (solo equipo de soporte)
                      </span>
                    </label>
                  )}
                  {!canManage && <span />}
                  <button
                    onClick={handleAddComment}
                    className="bg-blue-600 hover:bg-blue-700 text-white px-4 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                  >
                    Publicar
                  </button>
                </div>
              </div>
              )}
            </>
          )}
        </div>

        {/* Footer */}
        <div className="px-6 py-3.5 border-t border-slate-200 bg-slate-50 rounded-b-2xl">
          {isClosed ? (
            // 🔒 Ticket cerrado: bloqueo total de gestión (reasignar, reabrir, comentar)
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2 text-sm text-slate-500">
                <Lock size={14} className="text-slate-400" />
                Ticket cerrado. No se permite reasignar, reabrir ni agregar comentarios.
              </div>
              {isAdmin ? (
                <button
                  onClick={() => { if (confirm('¿Eliminar este ticket? Esta acción no se puede deshacer.')) onDelete(); }}
                  className="flex items-center gap-1.5 bg-red-500 hover:bg-red-600 text-white px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                >
                  <Trash2 size={14} /> Eliminar
                </button>
              ) : (
                <button
                  onClick={onClose}
                  className="bg-slate-200 hover:bg-slate-300 text-slate-700 px-4 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                >
                  Cerrar
                </button>
              )}
            </div>
          ) : isAdmin ? (
            <div className="flex flex-wrap items-center gap-3 justify-between">
              <div className="flex flex-wrap items-center gap-3">
                <div className="flex items-center gap-2">
                  <label className="text-sm font-semibold whitespace-nowrap">Estado:</label>
                  <select
                    value={status}
                    onChange={e => setStatus(e.target.value)}
                    className="border border-slate-200 rounded-lg px-2.5 py-1.5 text-sm focus:outline-none focus:border-blue-500 bg-white"
                  >
                    {STATUS_OPTIONS.map(o => (
                      <option key={o.value} value={o.value}>{o.label}</option>
                    ))}
                  </select>
                  <button
                    onClick={() => onUpdateStatus(status)}
                    className="bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                  >
                    Guardar
                  </button>
                </div>
                <div className="flex items-center gap-2">
                  <label className="text-sm font-semibold whitespace-nowrap">Prioridad:</label>
                  <select
                    value={priority}
                    onChange={e => setPriority(e.target.value)}
                    className="border border-slate-200 rounded-lg px-2.5 py-1.5 text-sm focus:outline-none focus:border-blue-500 bg-white"
                  >
                    {PRIORITY_OPTIONS.map(o => (
                      <option key={o.value} value={o.value}>{o.label}</option>
                    ))}
                  </select>
                  <button
                    onClick={() => onUpdatePriority(priority)}
                    disabled={priority === ticket.priority}
                    className="bg-blue-600 hover:bg-blue-700 disabled:bg-slate-300 disabled:cursor-not-allowed text-white px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                    title={priority === ticket.priority ? 'No hay cambios' : 'Recalcula el SLA desde la creación'}
                  >
                    Guardar
                  </button>
                </div>
                <div className="flex items-center gap-2">
                  <label className="text-sm font-semibold whitespace-nowrap">Responsable:</label>
                  <select
                    value={assignedTo}
                    onChange={e => setAssignedTo(e.target.value)}
                    className="border border-slate-200 rounded-lg px-2.5 py-1.5 text-sm focus:outline-none focus:border-blue-500 bg-white min-w-[200px]"
                  >
                    <option value="">— Sin asignar —</option>
                    {filteredResponsables.map(r => (
                      <option key={r.id} value={r.id}>
                        {r.name} ({r.role})
                      </option>
                    ))}
                  </select>
                  <button
                    onClick={() => onUpdateResponsable(assignedTo)}
                    className="bg-slate-200 hover:bg-slate-300 text-slate-700 px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                  >
                    Reasignar
                  </button>
                </div>
              </div>
              <button
                onClick={() => { if (confirm('¿Eliminar este ticket? Esta acción no se puede deshacer.')) onDelete(); }}
                className="flex items-center gap-1.5 bg-red-500 hover:bg-red-600 text-white px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
              >
                <Trash2 size={14} /> Eliminar
              </button>
            </div>
          ) : isResponsable ? (
            // 🆕 Vista MEJORADA para Técnicos/Seniors: estado + reasignar
            // Nota: la prioridad solo la modifica admin (control de gobierno SLA)
            <div className="flex flex-wrap items-center gap-3 justify-between">
              <div className="flex flex-wrap items-center gap-3">
                <div className="flex items-center gap-2">
                  <label className="text-sm font-semibold whitespace-nowrap">Estado:</label>
                  <select
                    value={status}
                    onChange={e => setStatus(e.target.value)}
                    className="border border-slate-200 rounded-lg px-2.5 py-1.5 text-sm focus:outline-none focus:border-blue-500 bg-white"
                  >
                    {STATUS_OPTIONS.map(o => (
                      <option key={o.value} value={o.value}>{o.label}</option>
                    ))}
                  </select>
                  <button
                    onClick={() => onUpdateStatus(status)}
                    className="bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                  >
                    Guardar
                  </button>
                </div>
                {/* 🆕 Reasignar disponible para responsables */}
                <div className="flex items-center gap-2">
                  <label className="text-sm font-semibold whitespace-nowrap">Pasar a:</label>
                  <select
                    value={assignedTo}
                    onChange={e => setAssignedTo(e.target.value)}
                    className="border border-slate-200 rounded-lg px-2.5 py-1.5 text-sm focus:outline-none focus:border-blue-500 bg-white min-w-[200px]"
                  >
                    {filteredResponsables.map(r => (
                      <option key={r.id} value={r.id}>
                        {r.name} ({r.role})
                      </option>
                    ))}
                  </select>
                  <button
                    onClick={() => onUpdateResponsable(assignedTo)}
                    className="bg-slate-200 hover:bg-slate-300 text-slate-700 px-3 py-1.5 rounded-lg text-sm font-semibold transition-colors"
                  >
                    Reasignar
                  </button>
                </div>
              </div>
              <button
                onClick={onClose}
                className="bg-slate-200 hover:bg-slate-300 text-slate-700 px-4 py-1.5 rounded-lg text-sm font-semibold transition-colors"
              >
                Cerrar
              </button>
            </div>
          ) : (
            <div className="flex items-center justify-between gap-3">
              <div className="flex items-center gap-2 text-xs text-slate-500">
                <ShieldCheck size={14} className="text-slate-400" />
                Solo el equipo de soporte puede modificar este ticket.
              </div>
              <button
                onClick={onClose}
                className="bg-slate-200 hover:bg-slate-300 text-slate-700 px-4 py-1.5 rounded-lg text-sm font-semibold transition-colors"
              >
                Cerrar
              </button>
            </div>
          )}
        </div>

      </div>
    </div>,
    document.body
  );
}