import { useState, useEffect, useRef, useMemo } from 'react';
import { Send, MessageSquare, Plus, Search, Lock, Circle, X, Wrench, Code, ShieldCheck, User as UserIcon, Bot } from 'lucide-react';
import { initials, avatarColor, formatDate } from '../utils/helpers';
import { BotWizard } from '../components/BotWizard';

function relativeTime(iso) {
  if (!iso) return '';
  const diff = (Date.now() - new Date(iso).getTime()) / 1000;
  if (diff < 60)        return 'ahora';
  if (diff < 3600)      return `hace ${Math.floor(diff / 60)} min`;
  if (diff < 86400)     return `hace ${Math.floor(diff / 3600)} h`;
  if (diff < 86400 * 7) return `hace ${Math.floor(diff / 86400)} d`;
  return new Date(iso).toLocaleDateString('es-MX', { day: '2-digit', month: 'short' });
}

function roleIcon(role) {
  switch (role) {
    case 'admin':   return <ShieldCheck size={10} className="text-blue-600" />;
    case 'tecnico': return <Wrench      size={10} className="text-orange-600" />;
    case 'senior':  return <Code        size={10} className="text-purple-600" />;
    default:        return <UserIcon    size={10} className="text-emerald-600" />;
  }
}

function StatusBadge({ status }) {
  const map = {
    open:      { label: 'Abierto',   className: 'bg-emerald-100 text-emerald-700' },
    closed:    { label: 'Cerrado',   className: 'bg-slate-200   text-slate-600' },
    escalated: { label: 'Escalado',  className: 'bg-amber-100   text-amber-700' },
  };
  const s = map[status] || map.open;
  return (
    <span className={`inline-flex items-center text-[0.6rem] font-bold px-2 py-0.5 rounded-full uppercase tracking-wider ${s.className}`}>
      {s.label}
    </span>
  );
}

function ConversationItem({ conv, active, onClick }) {
  return (
    <button
      onClick={onClick}
      className={`w-full text-left px-3 py-3 border-b border-slate-100 transition-colors ${
        active ? 'bg-blue-50' : 'hover:bg-slate-50'
      }`}
    >
      <div className="flex items-start gap-3">
        <span
          className="inline-flex items-center justify-center w-9 h-9 rounded-full text-[0.7rem] font-bold text-white flex-shrink-0 mt-0.5"
          style={{ background: avatarColor(conv.initiatorName) }}
        >
          {initials(conv.initiatorName)}
        </span>
        <div className="flex-1 min-w-0">
          <div className="flex items-center justify-between gap-2">
            <span className="text-sm font-semibold truncate flex items-center gap-1">
              {conv.initiatorName}
              {roleIcon(conv.initiatorRole)}
            </span>
            <span className="text-[0.65rem] text-slate-400 flex-shrink-0">
              {relativeTime(conv.lastMessageAt || conv.createdAt)}
            </span>
          </div>
          <div className="flex items-center justify-between gap-2 mt-0.5">
            <span className={`text-xs truncate ${conv.hasUnread ? 'font-semibold text-slate-700' : 'text-slate-500'}`}>
              {conv.subject || '(Sin asunto)'}
            </span>
            {conv.hasUnread && (
              <Circle size={8} className="text-blue-500 fill-blue-500 flex-shrink-0" />
            )}
          </div>
          <div className="mt-1.5 flex items-center gap-1.5">
            <StatusBadge status={conv.status} />
            {conv.ticketId && (
              <span className="text-[0.6rem] font-mono text-slate-400">
                #{String(conv.ticketId).padStart(4, '0')}
              </span>
            )}
          </div>
        </div>
      </div>
    </button>
  );
}

function MessageBubble({ msg, isOwn }) {
  return (
    <div className={`flex gap-2 ${isOwn ? 'flex-row-reverse' : ''}`}>
      {!isOwn && (
        <span
          className="inline-flex items-center justify-center w-7 h-7 rounded-full text-[0.6rem] font-bold text-white flex-shrink-0 mt-1"
          style={{ background: avatarColor(msg.senderName) }}
          title={msg.senderName}
        >
          {initials(msg.senderName)}
        </span>
      )}
      <div className={`max-w-[70%] ${isOwn ? 'items-end' : 'items-start'} flex flex-col gap-0.5`}>
        {!isOwn && (
          <span className="text-[0.65rem] font-semibold text-slate-500 px-1 flex items-center gap-1">
            {msg.senderName}
            {roleIcon(msg.senderRole)}
          </span>
        )}
        <div
          className={`px-3 py-2 rounded-2xl text-sm whitespace-pre-wrap leading-relaxed ${
            isOwn
              ? 'bg-blue-600 text-white rounded-br-sm'
              : 'bg-slate-100 text-slate-800 rounded-bl-sm'
          }`}
        >
          {msg.content}
        </div>
        <span className="text-[0.6rem] text-slate-400 px-1">
          {new Date(msg.createdAt).toLocaleTimeString('es-MX', { hour: '2-digit', minute: '2-digit' })}
        </span>
      </div>
    </div>
  );
}

function NewConversationModal({ onClose, onCreate }) {
  const [text, setText] = useState('');
  const [submitting, setSubmitting] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!text.trim() || submitting) return;
    setSubmitting(true);
    const ok = await onCreate(text);
    setSubmitting(false);
    if (ok) onClose();
  };

  return (
    <div
      className="fixed inset-0 bg-slate-900/50 backdrop-blur-sm flex items-center justify-center z-50 p-4"
      onClick={e => e.target === e.currentTarget && onClose()}
    >
      <div className="bg-white rounded-2xl w-full max-w-md shadow-2xl">
        <div className="flex items-start justify-between px-5 pt-4 pb-3 border-b border-slate-200">
          <h2 className="text-base font-bold">Nueva conversación</h2>
          <button
            onClick={onClose}
            className="bg-slate-100 hover:bg-slate-200 text-slate-500 rounded-lg p-1.5 transition-colors"
          >
            <X size={16} />
          </button>
        </div>
        <form onSubmit={handleSubmit} className="p-5">
          <label className="text-sm font-medium text-slate-700 mb-1.5 block">
            ¿En qué te podemos ayudar?
          </label>
          <textarea
            autoFocus
            value={text}
            onChange={e => setText(e.target.value)}
            placeholder="Escribe tu consulta. El equipo de soporte responderá en breve."
            className="w-full border border-slate-200 rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10 resize-y min-h-[120px]"
          />
          <div className="flex justify-end gap-2 mt-4">
            <button
              type="button"
              onClick={onClose}
              className="px-4 py-2 rounded-lg text-sm font-semibold bg-slate-200 hover:bg-slate-300 text-slate-700 transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              disabled={!text.trim() || submitting}
              className="flex items-center gap-1.5 px-4 py-2 rounded-lg text-sm font-semibold bg-blue-600 hover:bg-blue-700 disabled:bg-blue-300 text-white transition-colors"
            >
              <Send size={13} /> {submitting ? 'Enviando…' : 'Iniciar conversación'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}

export function Chats({ chats, user, onCreateTicket, showToast }) {
  const {
    conversations,
    loading,
    activeId,
    setActiveId,
    messages,
    loadingMessages,
    sendMessage,
    createConversation,
    markAsRead,
    updateConversation,
    currentUserId,
  } = chats;

  const [search, setSearch] = useState('');
  const [draft, setDraft]   = useState('');
  const [showNew, setShowNew] = useState(false);
  const [showBot, setShowBot] = useState(false);
  const messagesEndRef = useRef(null);

  const isUser = user?.role === 'user';
  const canManage = user?.role === 'admin' || user?.role === 'tecnico' || user?.role === 'senior';

  const activeConv = useMemo(
    () => conversations.find(c => c.id === activeId) || null,
    [conversations, activeId]
  );

  // Auto-scroll al final cuando llegan mensajes
  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages]);

  // Marcar como leído al abrir
  useEffect(() => {
    if (activeId) markAsRead(activeId);
  }, [activeId, messages.length, markAsRead]);

  const filtered = conversations.filter(c =>
    !search ||
    c.initiatorName.toLowerCase().includes(search.toLowerCase()) ||
    (c.subject || '').toLowerCase().includes(search.toLowerCase())
  );

  const handleSend = async (e) => {
    e.preventDefault();
    if (!draft.trim()) return;
    const ok = await sendMessage(draft);
    if (ok) setDraft('');
  };

  const handleCreate = async (text) => {
    const id = await createConversation(text);
    return !!id;
  };

  return (
    <div className="flex flex-col h-[calc(100vh-110px)] -mx-6 -my-6 sm:mx-0 sm:my-0">
      <div className="flex items-center justify-between mb-4 px-6 sm:px-0 pt-6 sm:pt-0">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">Conversaciones</h1>
          <p className="text-sm text-slate-500 mt-0.5">
            {isUser
              ? 'Chat con el equipo de soporte en tiempo real.'
              : `${conversations.length} conversación${conversations.length === 1 ? '' : 'es'} con usuarios.`
            }
          </p>
        </div>
        {isUser && (
          <button
            onClick={() => setShowBot(true)}
            className="flex items-center gap-1.5 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-semibold shadow-sm transition-colors"
          >
            <Bot size={14} /> Hablar con el asistente
          </button>
        )}
      </div>

      <div className="flex-1 grid grid-cols-[320px_1fr] max-md:grid-cols-1 bg-white border border-slate-200 rounded-2xl overflow-hidden shadow-sm min-h-0">
        {/* ── Panel lista ─────────────────────────────────────────── */}
        <div className={`flex flex-col border-r border-slate-200 min-h-0 ${activeId ? 'max-md:hidden' : ''}`}>
          <div className="p-3 border-b border-slate-200">
            <div className="relative">
              <Search size={14} className="absolute left-2.5 top-1/2 -translate-y-1/2 text-slate-400" />
              <input
                type="text"
                placeholder="Buscar…"
                value={search}
                onChange={e => setSearch(e.target.value)}
                className="w-full pl-8 pr-3 py-1.5 text-sm border border-slate-200 rounded-lg focus:outline-none focus:border-blue-500"
              />
            </div>
          </div>
          <div className="flex-1 overflow-y-auto">
            {loading ? (
              <div className="text-center text-sm text-slate-400 py-8">Cargando…</div>
            ) : filtered.length === 0 ? (
              <div className="text-center text-sm text-slate-400 py-8 px-4">
                {isUser
                  ? 'Aún no tienes conversaciones. Crea una nueva para escribir al equipo.'
                  : 'Aún no hay conversaciones de usuarios.'}
              </div>
            ) : (
              filtered.map(c => (
                <ConversationItem
                  key={c.id}
                  conv={c}
                  active={c.id === activeId}
                  onClick={() => setActiveId(c.id)}
                />
              ))
            )}
          </div>
        </div>

        {/* ── Panel mensajes ───────────────────────────────────────── */}
        <div className={`flex flex-col min-h-0 ${!activeId ? 'max-md:hidden' : ''}`}>
          {!activeConv ? (
            <div className="flex-1 flex items-center justify-center text-center text-slate-400 px-8">
              <div>
                <MessageSquare size={48} className="mx-auto mb-3 opacity-25" />
                <p className="text-sm">Selecciona una conversación para verla.</p>
              </div>
            </div>
          ) : (
            <>
              {/* Header del hilo */}
              <div className="px-5 py-3 border-b border-slate-200 flex items-center justify-between gap-3 flex-wrap">
                <div className="flex items-center gap-3 min-w-0">
                  <button
                    onClick={() => setActiveId(null)}
                    className="md:hidden text-slate-400 hover:text-slate-700"
                    aria-label="Volver"
                  >
                    ←
                  </button>
                  <span
                    className="inline-flex items-center justify-center w-9 h-9 rounded-full text-[0.7rem] font-bold text-white flex-shrink-0"
                    style={{ background: avatarColor(activeConv.initiatorName) }}
                  >
                    {initials(activeConv.initiatorName)}
                  </span>
                  <div className="min-w-0">
                    <div className="flex items-center gap-1.5">
                      <span className="text-sm font-semibold truncate">{activeConv.initiatorName}</span>
                      {roleIcon(activeConv.initiatorRole)}
                    </div>
                    <span className="text-xs text-slate-400 truncate block">
                      {activeConv.subject || '(Sin asunto)'}
                    </span>
                  </div>
                </div>
                <div className="flex items-center gap-2 flex-shrink-0">
                  <StatusBadge status={activeConv.status} />
                  {canManage && activeConv.status === 'open' && (
                    <button
                      onClick={() => updateConversation(activeConv.id, { status: 'closed' })}
                      className="text-xs text-slate-500 hover:text-slate-700 px-2 py-1 rounded hover:bg-slate-100"
                    >
                      Cerrar
                    </button>
                  )}
                  {canManage && activeConv.status === 'closed' && (
                    <button
                      onClick={() => updateConversation(activeConv.id, { status: 'open' })}
                      className="text-xs text-slate-500 hover:text-slate-700 px-2 py-1 rounded hover:bg-slate-100"
                    >
                      Reabrir
                    </button>
                  )}
                </div>
              </div>

              {/* Mensajes */}
              <div className="flex-1 overflow-y-auto px-5 py-4 bg-slate-50/30 flex flex-col gap-3">
                {loadingMessages ? (
                  <div className="text-center text-sm text-slate-400 py-4">Cargando mensajes…</div>
                ) : messages.length === 0 ? (
                  <div className="text-center text-sm text-slate-400 py-4">Sin mensajes todavía.</div>
                ) : (
                  messages.map(m => (
                    <MessageBubble
                      key={m.id}
                      msg={m}
                      isOwn={m.senderId === currentUserId}
                    />
                  ))
                )}
                <div ref={messagesEndRef} />
              </div>

              {/* Input */}
              {activeConv.status !== 'closed' ? (
                <form onSubmit={handleSend} className="p-3 border-t border-slate-200 bg-white">
                  <div className="flex items-end gap-2">
                    <textarea
                      value={draft}
                      onChange={e => setDraft(e.target.value)}
                      onKeyDown={e => {
                        if (e.key === 'Enter' && !e.shiftKey) {
                          e.preventDefault();
                          handleSend(e);
                        }
                      }}
                      placeholder="Escribe un mensaje. Enter para enviar, Shift+Enter para salto de línea."
                      rows={1}
                      className="flex-1 resize-none border border-slate-200 rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10 max-h-32"
                    />
                    <button
                      type="submit"
                      disabled={!draft.trim()}
                      className="flex items-center gap-1.5 bg-blue-600 hover:bg-blue-700 disabled:bg-blue-300 text-white px-4 py-2 rounded-lg text-sm font-semibold transition-colors flex-shrink-0"
                    >
                      <Send size={14} />
                    </button>
                  </div>
                </form>
              ) : (
                <div className="p-3 border-t border-slate-200 bg-slate-50 text-xs text-slate-500 text-center flex items-center justify-center gap-1.5">
                  <Lock size={11} /> Esta conversación está cerrada.
                </div>
              )}
            </>
          )}
        </div>
      </div>

      {showNew && (
        <NewConversationModal
          onClose={() => setShowNew(false)}
          onCreate={handleCreate}
        />
      )}

      {showBot && (
        <BotWizard
          user={user}
          showToast={showToast}
          onClose={() => setShowBot(false)}
          onCreateTicket={onCreateTicket}
          onTalkToHuman={handleCreate}
        />
      )}
    </div>
  );
}
