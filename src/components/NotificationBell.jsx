import { useState } from 'react';
import { Bell, Check, CheckCheck, Trash2, X, UserPlus, MessageSquare, RefreshCw } from 'lucide-react';
import { formatDate } from '../utils/helpers';

// Mapeo de tipos de notificación a iconos
function getNotificationIcon(type) {
  switch (type) {
    case 'ticket_assigned': return UserPlus;
    case 'new_comment':     return MessageSquare;
    case 'status_changed':  return RefreshCw;
    case 'mention':         return MessageSquare;
    default:                return Bell;
  }
}

// Color del icono según tipo
function getNotificationColor(type) {
  switch (type) {
    case 'ticket_assigned': return 'text-blue-600 bg-blue-100';
    case 'new_comment':     return 'text-purple-600 bg-purple-100';
    case 'status_changed':  return 'text-emerald-600 bg-emerald-100';
    case 'mention':         return 'text-amber-600 bg-amber-100';
    default:                return 'text-slate-600 bg-slate-100';
  }
}

// Item individual de notificación
function NotificationItem({ notification, onClick, onMarkAsRead, onDelete }) {
  const Icon = getNotificationIcon(notification.type);
  const colorClass = getNotificationColor(notification.type);

  const handleClick = () => {
    if (!notification.is_read) {
      onMarkAsRead(notification.id);
    }
    if (notification.ticket_id) {
      onClick(notification.ticket_id);
    }
  };

  return (
    <div
      className={`relative flex gap-3 px-4 py-3 hover:bg-slate-50 transition-colors cursor-pointer border-b border-slate-100 last:border-b-0 ${
        !notification.is_read ? 'bg-blue-50/50' : ''
      }`}
      onClick={handleClick}
    >
      {/* Indicador de no leída */}
      {!notification.is_read && (
        <div className="absolute left-1.5 top-1/2 -translate-y-1/2 w-1.5 h-1.5 rounded-full bg-blue-600" />
      )}

      {/* Icono */}
      <div className={`flex-shrink-0 w-8 h-8 rounded-lg flex items-center justify-center ${colorClass}`}>
        <Icon size={15} />
      </div>

      {/* Contenido */}
      <div className="flex-1 min-w-0">
        <div className="text-sm font-semibold text-slate-800 truncate">
          {notification.title}
        </div>
        {notification.message && (
          <div className="text-xs text-slate-600 mt-0.5 line-clamp-2">
            {notification.message}
          </div>
        )}
        <div className="text-[0.65rem] text-slate-400 mt-1">
          {formatDate(notification.created_at)}
        </div>
      </div>

      {/* Botón eliminar (visible al hover) */}
      <button
        onClick={(e) => {
          e.stopPropagation();
          onDelete(notification.id);
        }}
        className="flex-shrink-0 self-start opacity-0 group-hover:opacity-100 hover:bg-red-100 hover:text-red-600 rounded p-1 transition-all"
        title="Eliminar"
      >
        <X size={13} />
      </button>
    </div>
  );
}

export function NotificationBell({
  notifications,
  unreadCount,
  onTicketClick,
  onMarkAsRead,
  onMarkAllAsRead,
  onDelete,
  onClearRead,
}) {
  const [open, setOpen] = useState(false);

  const handleTicketClick = (ticketId) => {
    setOpen(false);
    if (onTicketClick) onTicketClick(ticketId);
  };

  const hasReadNotifications = notifications.some(n => n.is_read);

  return (
    <div className="relative flex-shrink-0">
      {/* Campanita */}
      <button
        onClick={() => setOpen(d => !d)}
        className="relative bg-white/10 hover:bg-white/20 text-white p-2 rounded-xl transition-colors"
        title="Notificaciones"
      >
        <Bell size={18} />
        {unreadCount > 0 && (
          <span className="absolute -top-1 -right-1 min-w-[18px] h-[18px] flex items-center justify-center text-[0.62rem] font-bold bg-red-500 text-white rounded-full px-1 border-2 border-blue-700">
            {unreadCount > 99 ? '99+' : unreadCount}
          </span>
        )}
      </button>

      {open && (
        <>
          {/* Backdrop */}
          <div className="fixed inset-0 z-10" onClick={() => setOpen(false)} />

          {/* Panel */}
          <div className="absolute right-0 mt-2 w-[380px] max-w-[calc(100vw-32px)] bg-white rounded-2xl shadow-xl border border-slate-200 z-20 overflow-hidden">
            
            {/* Header del panel */}
            <div className="px-4 py-3 border-b border-slate-100 flex items-center justify-between">
              <div className="flex items-center gap-2">
                <Bell size={16} className="text-slate-500" />
                <h3 className="font-semibold text-sm">Notificaciones</h3>
                {unreadCount > 0 && (
                  <span className="text-[0.62rem] font-bold bg-blue-600 text-white px-2 py-0.5 rounded-full">
                    {unreadCount} nuevas
                  </span>
                )}
              </div>
              <div className="flex items-center gap-1">
                {unreadCount > 0 && (
                  <button
                    onClick={onMarkAllAsRead}
                    className="text-xs text-blue-600 hover:text-blue-700 font-medium px-2 py-1 rounded hover:bg-blue-50 transition-colors flex items-center gap-1"
                    title="Marcar todas como leídas"
                  >
                    <CheckCheck size={12} />
                    Marcar leídas
                  </button>
                )}
                {hasReadNotifications && (
                  <button
                    onClick={() => {
                      if (confirm('¿Eliminar las notificaciones leídas?')) {
                        onClearRead();
                      }
                    }}
                    className="text-xs text-slate-500 hover:text-red-600 font-medium px-2 py-1 rounded hover:bg-red-50 transition-colors"
                    title="Limpiar leídas"
                  >
                    <Trash2 size={12} />
                  </button>
                )}
              </div>
            </div>

            {/* Lista de notificaciones */}
            <div className="max-h-[480px] overflow-y-auto">
              {notifications.length === 0 ? (
                <div className="text-center text-slate-400 py-12 px-4">
                  <Bell size={32} className="mx-auto mb-2 opacity-25" />
                  <p className="text-sm font-medium">No tienes notificaciones</p>
                  <p className="text-xs mt-1">Te avisaremos cuando pase algo importante</p>
                </div>
              ) : (
                <div className="group">
                  {notifications.map(n => (
                    <div key={n.id} className="group">
                      <NotificationItem
                        notification={n}
                        onClick={handleTicketClick}
                        onMarkAsRead={onMarkAsRead}
                        onDelete={onDelete}
                      />
                    </div>
                  ))}
                </div>
              )}
            </div>

            {/* Footer */}
            {notifications.length > 0 && (
              <div className="px-4 py-2 border-t border-slate-100 bg-slate-50 text-center">
                <span className="text-[0.65rem] text-slate-400">
                  Mostrando las últimas {notifications.length} notificaciones
                </span>
              </div>
            )}
          </div>
        </>
      )}
    </div>
  );
}