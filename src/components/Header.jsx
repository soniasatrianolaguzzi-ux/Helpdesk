import { PanelLeft } from 'lucide-react';
import { NotificationBell } from './NotificationBell';

export function Header({
  onToggleSidebar,
  notifications, unreadCount, onTicketClick,
  onMarkAsRead, onMarkAllAsRead, onDeleteNotification, onClearReadNotifications,
}) {
  return (
    <header className="sticky top-0 z-40 shadow-lg shadow-black/20" style={{ backgroundColor: '#fb2c36' }}>
      <div className="px-6 h-[62px] flex items-center justify-between gap-4">
        <div className="flex items-center gap-3">
          <button
            onClick={onToggleSidebar}
            className="p-1.5 rounded-lg text-white/90 hover:bg-white/15 hover:text-white transition-colors"
            aria-label="Alternar menú"
          >
            <PanelLeft size={20} />
          </button>
          <div className="flex items-center gap-2 text-white font-bold text-lg tracking-tight select-none flex-shrink-0">
            <img src="/tcm_logo_blanco.png" alt="TCM" className="h-8 w-auto" />
          </div>
        </div>

        {unreadCount > 0 && (
          <NotificationBell
            notifications={notifications || []}
            unreadCount={unreadCount}
            onTicketClick={onTicketClick}
            onMarkAsRead={onMarkAsRead}
            onMarkAllAsRead={onMarkAllAsRead}
            onDelete={onDeleteNotification}
            onClearRead={onClearReadNotifications}
          />
        )}
      </div>
    </header>
  );
}
