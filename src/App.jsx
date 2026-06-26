import { useState, useCallback, useEffect } from 'react';
import { Header }     from './components/Header';
import { Sidebar }    from './components/Sidebar';
import { Toast }      from './components/Toast';
import { TicketModal } from './components/TicketModal';
import { Dashboard }  from './views/Dashboard';
import { NewTicket }  from './views/NewTicket';
import { TicketList } from './views/TicketList';
import { MyTickets }  from './views/MyTickets';
import { Login }      from './views/Login';
import { Register }   from './views/Register';
import { UserManagement } from './views/UserManagement';
import { AssignmentManagement } from './views/AssignmentManagement';
import { SlaPolicies } from './views/SlaPolicies';
import { Chats }       from './views/Chats';
import { useTickets } from './store/useTickets';
import { useAuth }    from './store/useAuth';
import { useNotifications } from './store/useNotifications';
import { useAssignments } from './store/useAssignments';
import { useChats }   from './store/useChats';
import { priorityToImpactUrgency } from './utils/helpers';

const PRIORITY_LABELS = {
  low:      'Baja',
  medium:   'Media',
  high:     'Alta',
  critical: 'Crítica',
};

const ALLOWED = {
  admin:   ['dashboard', 'new-ticket', 'tickets', 'users', 'assignments', 'sla-policies', 'chats'],
  tecnico: ['my-assigned', 'my-tickets', 'new-ticket', 'chats'],   // 🆕 ahora pueden crear tickets
  senior:  ['my-assigned', 'my-tickets', 'new-ticket', 'chats'],   // 🆕 ahora pueden crear tickets
  user:    ['my-tickets', 'new-ticket', 'chats'],
};

function canAccess(role, view) {
  return ALLOWED[role]?.includes(view) ?? false;
}

function getDefaultView(role) {
  switch (role) {
    case 'admin':   return 'dashboard';
    case 'tecnico': return 'my-assigned';
    case 'senior':  return 'my-assigned';
    case 'user':    return 'my-tickets';
    default:        return 'my-tickets';
  }
}

// 🆕 A dónde ir después de crear un ticket
function getPostCreateView(role) {
  switch (role) {
    case 'admin':   return 'tickets';
    case 'tecnico': return 'my-assigned';
    case 'senior':  return 'my-assigned';
    case 'user':    return 'my-tickets';
    default:        return 'my-tickets';
  }
}

export default function App() {
  const { 
    user, login, register, logout,
    createUser, listUsers, updateUserRole, deleteUser,
  } = useAuth();
  
  const [authView, setAuthView] = useState('login');
  const [view, setView] = useState('dashboard');
  const [activeTicketId, setActiveTicketId] = useState(null);
  const [toast, setToast] = useState({ message: '', type: 'success' });
  const [sidebarCollapsed, setSidebarCollapsed] = useState(false);

  const { 
    tickets, 
    responsables,
    addTicket, 
    updateTicket, 
    deleteTicket, 
    addComment,
    getAttachmentUrl,
    deleteAttachment,
  } = useTickets();

  const {
    notifications,
    unreadCount,
    markAsRead,
    markAllAsRead,
    deleteNotification,
    clearReadNotifications,
  } = useNotifications();

  const chats = useChats(user?.role);

  const {
    categories: assignmentCategories,
    assignments,
    allUsers,
    workloads,
    loading: assignmentsLoading,
    addAssignment,
    removeAssignment,
  } = useAssignments();

  useEffect(() => {
    if (user) {
      setView(getDefaultView(user.role));
      setActiveTicketId(null);
    }
  }, [user?.id]);

  const showToast = useCallback((msg, type = 'success') => setToast({ message: msg, type }), []);
  const hideToast = useCallback(() => setToast(t => ({ ...t, message: '' })), []);

  const navigate = useCallback((v) => {
    if (!canAccess(user?.role, v)) return;
    setView(v);
  }, [user?.role]);

  const handleLogout = useCallback(async () => {
    console.log('🔴 PASO 5: handleLogout inició');
    try {
      await logout();
      console.log('🔴 PASO 6: logout() completó');
    } catch (e) {
      console.log('🔴 ERROR en logout:', e);
    }
    setAuthView('login');
    console.log('🔴 PASO 7: setAuthView("login") ejecutado');
  }, [logout]);

  if (!user) {
    return authView === 'login' ? (
      <Login
        onLogin={login}
        onGoRegister={() => setAuthView('register')}
      />
    ) : (
      <Register
        onRegister={register}
        onGoLogin={() => setAuthView('login')}
      />
    );
  }

  const activeTicket = tickets.find(t => t.id === activeTicketId) ?? null;

  return (
    <div className="min-h-screen flex bg-slate-100">
      <Sidebar
        view={view}
        onNavigate={navigate}
        user={user}
        collapsed={sidebarCollapsed}
        onLogout={handleLogout}
      />

      <div className="flex-1 flex flex-col min-w-0">
        <Header
          onToggleSidebar={() => setSidebarCollapsed(c => !c)}
          notifications={notifications}
          unreadCount={unreadCount}
          onTicketClick={setActiveTicketId}
          onMarkAsRead={markAsRead}
          onMarkAllAsRead={markAllAsRead}
          onDeleteNotification={deleteNotification}
          onClearReadNotifications={clearReadNotifications}
        />
        <main className="flex-1 px-6 py-8 min-w-0">
          <div className="max-w-6xl mx-auto">

        {view === 'dashboard' && canAccess(user.role, 'dashboard') && (
          <Dashboard tickets={tickets} onTicketClick={setActiveTicketId} />
        )}

        {view === 'tickets' && canAccess(user.role, 'tickets') && (
          <TicketList tickets={tickets} onTicketClick={setActiveTicketId} onNavigate={navigate} />
        )}

        {view === 'my-tickets' && canAccess(user.role, 'my-tickets') && (
          <MyTickets tickets={tickets} user={user} onTicketClick={setActiveTicketId} onNavigate={navigate} />
        )}

        {view === 'my-assigned' && canAccess(user.role, 'my-assigned') && (() => {
          const misAsignados = tickets.filter(t => t.assigned_to === user.id);
          return (
            <div>
              <h1 className="text-2xl font-bold mb-6 tracking-tight">
                Mis Tickets Asignados
              </h1>
              {misAsignados.length === 0 ? (
                <div className="bg-white rounded-2xl p-12 text-center shadow-sm border border-slate-200">
                  <p className="text-slate-500">No tienes tickets asignados por ahora.</p>
                  <p className="text-xs text-slate-400 mt-2">
                    Cuando el admin te asigne un ticket, aparecerá aquí.
                  </p>
                </div>
              ) : (
                <TicketList tickets={misAsignados} onTicketClick={setActiveTicketId} onNavigate={navigate} />
              )}
            </div>
          );
        })()}

        {view === 'new-ticket' && canAccess(user.role, 'new-ticket') && (
          <NewTicket
            user={user}
            responsables={responsables}
            onSubmit={async (data) => {
              const result = await addTicket(data);
              const fileCount = data.files?.length || 0;
              
              let message = 'Ticket creado exitosamente.';
              if (result?.autoAssigned && result?.assignedToName) {
                message = `Ticket creado y auto-asignado a ${result.assignedToName} 🤖`;
              } else if (fileCount > 0) {
                message = `Ticket creado con ${fileCount} archivo(s) adjunto(s).`;
              }
              
              showToast(message);
              navigate(getPostCreateView(user.role));
            }}
          />
        )}

        {view === 'users' && canAccess(user.role, 'users') && (
          <UserManagement
            createUser={createUser}
            listUsers={listUsers}
            updateUserRole={updateUserRole}
            deleteUser={deleteUser}
            currentUserId={user.id}
          />
        )}

        {view === 'assignments' && canAccess(user.role, 'assignments') && (
          <AssignmentManagement
            categories={assignmentCategories}
            assignments={assignments}
            allUsers={allUsers}
            workloads={workloads}
            loading={assignmentsLoading}
            addAssignment={addAssignment}
            removeAssignment={removeAssignment}
          />
        )}

        {view === 'sla-policies' && canAccess(user.role, 'sla-policies') && (
          <SlaPolicies showToast={showToast} />
        )}

        {view === 'chats' && canAccess(user.role, 'chats') && (
          <Chats
            chats={chats}
            user={user}
            onCreateTicket={addTicket}
            showToast={showToast}
          />
        )}

          </div>
        </main>
      </div>

      {activeTicket && (
        <TicketModal
          ticket={activeTicket}
          userRole={user.role}
          responsables={responsables}
          getAttachmentUrl={getAttachmentUrl}
          deleteAttachment={deleteAttachment}
          onClose={() => setActiveTicketId(null)}
          onUpdateStatus={(status) => {
            updateTicket(activeTicketId, { status });
            setActiveTicketId(null);
            showToast('Estado actualizado correctamente.');
          }}
          onUpdateResponsable={(assignedTo) => {
            updateTicket(activeTicketId, { assigned_to: assignedTo });
            setActiveTicketId(null);
            showToast('Responsable actualizado correctamente.');
          }}
          onUpdatePriority={async (newPriority) => {
            if (newPriority === activeTicket.priority) {
              setActiveTicketId(null);
              return;
            }
            const oldLabel = PRIORITY_LABELS[activeTicket.priority] || activeTicket.priority;
            const newLabel = PRIORITY_LABELS[newPriority] || newPriority;
            const { impact, urgency } = priorityToImpactUrgency(newPriority);
            await updateTicket(activeTicketId, { impact, urgency });
            await addComment(activeTicketId, {
              author: user.name,
              text: `Prioridad reclasificada: ${oldLabel} → ${newLabel}. SLA recalculado desde la fecha de creación.`,
              internal: true,
            });
            setActiveTicketId(null);
            showToast('Prioridad y SLA actualizados.');
          }}
          onDelete={() => {
            deleteTicket(activeTicketId);
            setActiveTicketId(null);
            showToast('Ticket eliminado.');
          }}
          onAddComment={(comment) => {
            addComment(activeTicketId, comment);
            showToast('Comentario publicado.');
          }}
        />
      )}

      <Toast message={toast.message} type={toast.type} onHide={hideToast} />
    </div>
  );
}