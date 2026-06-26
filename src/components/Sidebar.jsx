import { useState } from 'react';
import {
  LayoutDashboard, FilePlus, Ticket, Inbox, Users, UserCog,
  ClipboardList, ChevronsUpDown, LogOut, ShieldCheck, User, Wrench, Code, Timer,
  MessageSquare,
} from 'lucide-react';
import { initials, avatarColor } from '../utils/helpers';

const VIEWS_BY_ROLE = {
  admin: [
    { section: 'Plataforma', items: [
      { id: 'dashboard',  label: 'Dashboard',       Icon: LayoutDashboard },
      { id: 'new-ticket', label: 'Nueva Solicitud', Icon: FilePlus },
      { id: 'tickets',    label: 'Tickets',         Icon: Ticket },
      { id: 'chats',      label: 'Chats',           Icon: MessageSquare },
    ]},
    { section: 'Administración', items: [
      { id: 'assignments',  label: 'Asignaciones',     Icon: UserCog },
      { id: 'users',        label: 'Usuarios',         Icon: Users },
      { id: 'sla-policies', label: 'Políticas de SLA', Icon: Timer },
    ]},
  ],
  tecnico: [
    { section: 'Plataforma', items: [
      { id: 'my-assigned', label: 'Mis Tickets Asignados', Icon: Inbox },
      { id: 'my-tickets',  label: 'Mis Tickets',           Icon: ClipboardList },
      { id: 'new-ticket',  label: 'Nueva Solicitud',       Icon: FilePlus },
      { id: 'chats',       label: 'Chats',                 Icon: MessageSquare },
    ]},
  ],
  senior: [
    { section: 'Plataforma', items: [
      { id: 'my-assigned', label: 'Mis Tickets Asignados', Icon: Inbox },
      { id: 'my-tickets',  label: 'Mis Tickets',           Icon: ClipboardList },
      { id: 'new-ticket',  label: 'Nueva Solicitud',       Icon: FilePlus },
      { id: 'chats',       label: 'Chats',                 Icon: MessageSquare },
    ]},
  ],
  user: [
    { section: 'Plataforma', items: [
      { id: 'my-tickets', label: 'Mis Tickets',     Icon: ClipboardList },
      { id: 'new-ticket', label: 'Nueva Solicitud', Icon: FilePlus },
      { id: 'chats',      label: 'Chats',           Icon: MessageSquare },
    ]},
  ],
};

function getRoleBadge(role) {
  switch (role) {
    case 'admin':
      return { label: 'Administrador', Icon: ShieldCheck, className: 'bg-blue-100 text-blue-700' };
    case 'tecnico':
      return { label: 'Técnico', Icon: Wrench, className: 'bg-orange-100 text-orange-700' };
    case 'senior':
      return { label: 'Senior', Icon: Code, className: 'bg-purple-100 text-purple-700' };
    case 'user':
    default:
      return { label: 'Usuario Final', Icon: User, className: 'bg-emerald-100 text-emerald-700' };
  }
}

export function Sidebar({ view, onNavigate, user, collapsed, onLogout }) {
  const [userMenuOpen, setUserMenuOpen] = useState(false);
  const sections = VIEWS_BY_ROLE[user?.role] || VIEWS_BY_ROLE.user;
  const badge = getRoleBadge(user?.role);
  const RoleIcon = badge.Icon;

  return (
    <aside
      className={`sticky top-0 h-screen bg-white transition-all duration-200 flex flex-col flex-shrink-0 overflow-hidden ${
        collapsed ? 'w-0' : 'w-60 border-r border-slate-200'
      }`}
    >
      <div className="h-[62px] flex items-center justify-between gap-2 px-3 flex-shrink-0">
        <div
          className="w-9 h-9 rounded-lg flex-shrink-0"
          style={{ backgroundColor: '#fb2c36' }}
        />
        <button
          className="p-1.5 rounded-lg text-slate-400 hover:bg-slate-100 hover:text-slate-600 transition-colors"
          aria-label="Selector"
        >
          <ChevronsUpDown size={16} />
        </button>
      </div>

      <nav className="flex-1 p-3 space-y-4 overflow-y-auto">
        {sections.map(section => (
          <div key={section.section} className="space-y-1">
            <div className="px-3 pt-1 pb-1 text-[0.7rem] font-medium text-slate-500 tracking-tight">
              {section.section}
            </div>
            {section.items.map(v => {
              const Icon = v.Icon;
              const active = view === v.id;
              return (
                <button
                  key={v.id}
                  onClick={() => onNavigate(v.id)}
                  className={`w-full flex items-center gap-3 px-3 py-2 rounded-lg text-sm font-medium transition-colors ${
                    active
                      ? 'bg-red-50 text-red-700'
                      : 'text-slate-600 hover:bg-slate-100 hover:text-slate-800'
                  }`}
                >
                  <Icon size={18} className="flex-shrink-0" />
                  <span className="truncate">{v.label}</span>
                </button>
              );
            })}
          </div>
        ))}
      </nav>

      <div className="border-t border-slate-200 p-3">
        <div className="relative">
          <button
            onClick={() => setUserMenuOpen(o => !o)}
            className="w-full flex items-center gap-2 px-2 py-2 rounded-lg hover:bg-slate-100 transition-colors"
          >
            <span
              className="inline-flex items-center justify-center w-8 h-8 rounded-full text-[0.65rem] font-bold text-white flex-shrink-0"
              style={{ background: avatarColor(user?.name || '') }}
            >
              {initials(user?.name || '')}
            </span>
            <div className="flex-1 min-w-0 text-left">
              <div className="text-sm font-semibold text-slate-800 truncate">{user?.name}</div>
              <div className="text-xs text-slate-400 truncate">{user?.email}</div>
            </div>
            <ChevronsUpDown size={14} className="text-slate-400 flex-shrink-0" />
          </button>

          {userMenuOpen && (
            <>
              <div className="fixed inset-0 z-10" onClick={() => setUserMenuOpen(false)} />
              <div className="absolute z-20 bg-white rounded-2xl shadow-xl border border-slate-200 overflow-hidden left-0 right-0 bottom-full mb-2">
                <div className="px-4 py-3.5 border-b border-slate-100">
                  <span className={`inline-flex items-center gap-1 text-[0.65rem] font-bold px-2.5 py-1 rounded-full uppercase tracking-wider ${badge.className}`}>
                    <RoleIcon size={10} />
                    {badge.label}
                  </span>
                </div>
                <button
                  onClick={() => {
                    setUserMenuOpen(false);
                    onLogout();
                  }}
                  className="w-full flex items-center gap-2.5 px-4 py-3 text-sm text-slate-600 hover:bg-slate-50 transition-colors"
                >
                  <LogOut size={15} className="text-slate-400" />
                  Cerrar Sesión
                </button>
              </div>
            </>
          )}
        </div>
      </div>
    </aside>
  );
}
