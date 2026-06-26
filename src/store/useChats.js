import { useState, useEffect, useCallback, useRef } from 'react';
import { supabase } from '../lib/supabaseClient.js';

const STORAGE_KEY = 'helpdesk-supabase-auth';

function getSupabaseAuth() {
  const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
  const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

  let token = supabaseAnonKey;
  const stored = localStorage.getItem(STORAGE_KEY);
  if (stored) {
    try {
      const parsed = JSON.parse(stored);
      token = parsed.access_token || supabaseAnonKey;
    } catch {}
  }

  return { supabaseUrl, supabaseAnonKey, token };
}

function getCurrentUserId() {
  const { token } = getSupabaseAuth();
  if (!token) return null;
  try {
    const payload = JSON.parse(atob(token.split('.')[1]));
    return payload.sub;
  } catch {
    return null;
  }
}

function mapConversation(c) {
  return {
    id:             c.id,
    initiatorId:    c.initiator_id,
    initiatorName:  c.initiator?.name || 'Sin nombre',
    initiatorRole:  c.initiator?.role || 'user',
    ticketId:       c.ticket_id,
    subject:        c.subject,
    status:         c.status,
    lastMessageAt:  c.last_message_at,
    createdAt:      c.created_at,
  };
}

function mapMessage(m) {
  return {
    id:             m.id,
    conversationId: m.conversation_id,
    senderId:       m.sender_id,
    senderName:     m.sender?.name || 'Sin nombre',
    senderRole:     m.sender?.role || 'user',
    content:        m.content,
    createdAt:      m.created_at,
    editedAt:       m.edited_at,
  };
}

export function useChats(userRole) {
  const [conversations, setConversations]     = useState([]);
  const [activeId, setActiveId]               = useState(null);
  const [messages, setMessages]               = useState([]);
  const [loading, setLoading]                 = useState(true);
  const [loadingMessages, setLoadingMessages] = useState(false);
  const [reads, setReads]                     = useState({}); // conversationId -> last_read_at ISO

  const convChannelRef = useRef(null);
  const msgChannelRef  = useRef(null);
  const activeIdRef    = useRef(null);
  const dataLoadedRef  = useRef(false);

  // Mantener ref de activeId para el callback de Realtime
  useEffect(() => { activeIdRef.current = activeId; }, [activeId]);

  // ─── Cargar conversaciones ──────────────────────────────────────────────
  const loadConversations = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();

    try {
      const response = await fetch(
        `${supabaseUrl}/rest/v1/chat_conversations?select=*,initiator:profiles!chat_conversations_initiator_id_fkey(name,role)&order=last_message_at.desc.nullslast,created_at.desc`,
        {
          headers: {
            'apikey': supabaseAnonKey,
            'Authorization': `Bearer ${token}`,
            'Accept': 'application/json',
          },
        }
      );

      if (response.ok) {
        const data = await response.json();
        setConversations((data || []).map(mapConversation));
      } else {
        console.error('Error cargando conversaciones:', response.status, await response.text());
      }
    } catch (err) {
      console.error('Error de red cargando conversaciones:', err);
    } finally {
      setLoading(false);
    }
  }, []);

  // ─── Cargar recibos de lectura ──────────────────────────────────────────
  const loadReads = useCallback(async () => {
    const userId = getCurrentUserId();
    if (!userId) return;

    const { data, error } = await supabase
      .from('chat_reads')
      .select('conversation_id,last_read_at')
      .eq('user_id', userId);

    if (error) {
      console.error('Error cargando recibos:', error);
      return;
    }

    const map = {};
    (data || []).forEach(r => { map[r.conversation_id] = r.last_read_at; });
    setReads(map);
  }, []);

  // ─── Cargar mensajes de una conversación ────────────────────────────────
  const loadMessages = useCallback(async (conversationId) => {
    if (!conversationId) {
      setMessages([]);
      return;
    }

    setLoadingMessages(true);
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();

    try {
      const response = await fetch(
        `${supabaseUrl}/rest/v1/chat_messages?conversation_id=eq.${conversationId}&select=*,sender:profiles!chat_messages_sender_id_fkey(name,role)&order=created_at.asc`,
        {
          headers: {
            'apikey': supabaseAnonKey,
            'Authorization': `Bearer ${token}`,
            'Accept': 'application/json',
          },
        }
      );

      if (response.ok) {
        const data = await response.json();
        setMessages((data || []).map(mapMessage));
      } else {
        console.error('Error cargando mensajes:', response.status);
      }
    } catch (err) {
      console.error('Error de red cargando mensajes:', err);
    } finally {
      setLoadingMessages(false);
    }
  }, []);

  // ─── Realtime: nuevas conversaciones / cambios ──────────────────────────
  const subscribeConversations = useCallback(() => {
    if (convChannelRef.current) {
      supabase.removeChannel(convChannelRef.current);
    }

    const channel = supabase
      .channel('chat_conversations_feed')
      .on('postgres_changes', { event: 'INSERT', schema: 'public', table: 'chat_conversations' }, () => {
        loadConversations();
      })
      .on('postgres_changes', { event: 'UPDATE', schema: 'public', table: 'chat_conversations' }, (payload) => {
        // refrescar la lista para reordenar por last_message_at
        setConversations(prev => {
          const updated = prev.map(c => c.id === payload.new.id
            ? { ...c, status: payload.new.status, ticketId: payload.new.ticket_id, lastMessageAt: payload.new.last_message_at, subject: payload.new.subject }
            : c
          );
          updated.sort((a, b) => {
            const aT = a.lastMessageAt || a.createdAt;
            const bT = b.lastMessageAt || b.createdAt;
            return new Date(bT) - new Date(aT);
          });
          return updated;
        });
      })
      .on('postgres_changes', { event: 'DELETE', schema: 'public', table: 'chat_conversations' }, (payload) => {
        setConversations(prev => prev.filter(c => c.id !== payload.old.id));
      })
      .subscribe();

    convChannelRef.current = channel;
  }, [loadConversations]);

  // ─── Realtime: nuevos mensajes ──────────────────────────────────────────
  const subscribeMessages = useCallback(() => {
    if (msgChannelRef.current) {
      supabase.removeChannel(msgChannelRef.current);
    }

    const channel = supabase
      .channel('chat_messages_feed')
      .on('postgres_changes', { event: 'INSERT', schema: 'public', table: 'chat_messages' }, async (payload) => {
        const msg = payload.new;
        // Si es de la conversación activa, lo agregamos a los mensajes
        if (msg.conversation_id === activeIdRef.current) {
          // Buscamos el nombre/rol del sender
          const { data: profile } = await supabase
            .from('profiles')
            .select('name,role')
            .eq('id', msg.sender_id)
            .single();
          const enriched = mapMessage({ ...msg, sender: profile });
          setMessages(prev => prev.some(m => m.id === enriched.id) ? prev : [...prev, enriched]);
        }
      })
      .subscribe();

    msgChannelRef.current = channel;
  }, []);

  // ─── Inicialización ─────────────────────────────────────────────────────
  useEffect(() => {
    if (dataLoadedRef.current) return;
    dataLoadedRef.current = true;

    loadConversations();
    loadReads();
    subscribeConversations();
    subscribeMessages();

    return () => {
      if (convChannelRef.current) supabase.removeChannel(convChannelRef.current);
      if (msgChannelRef.current)  supabase.removeChannel(msgChannelRef.current);
    };
  }, [loadConversations, loadReads, subscribeConversations, subscribeMessages]);

  // ─── Cuando cambia la conversación activa, cargar sus mensajes ──────────
  useEffect(() => {
    loadMessages(activeId);
  }, [activeId, loadMessages]);

  // ─── Crear conversación (solo role=user) ────────────────────────────────
  const createConversation = useCallback(async (firstMessage, opts = {}) => {
    const userId = getCurrentUserId();
    if (!userId) return null;
    if (userRole !== 'user') {
      console.warn('Solo usuarios pueden iniciar conversaciones.');
      return null;
    }
    const text = firstMessage?.trim();
    if (!text) return null;

    const { data: conv, error: convError } = await supabase
      .from('chat_conversations')
      .insert({
        initiator_id: userId,
        ticket_id:    opts.ticketId || null,
        subject:      opts.subject  || text.slice(0, 80),
      })
      .select()
      .single();

    if (convError) {
      console.error('Error creando conversación:', convError);
      alert('No se pudo iniciar la conversación: ' + convError.message);
      return null;
    }

    const { error: msgError } = await supabase
      .from('chat_messages')
      .insert({
        conversation_id: conv.id,
        sender_id:       userId,
        content:         text,
      });

    if (msgError) {
      console.error('Error enviando primer mensaje:', msgError);
    }

    await loadConversations();
    setActiveId(conv.id);
    return conv.id;
  }, [userRole, loadConversations]);

  // ─── Enviar mensaje a la conversación activa ────────────────────────────
  const sendMessage = useCallback(async (text) => {
    const userId = getCurrentUserId();
    const cid = activeIdRef.current;
    if (!userId || !cid) return false;
    const trimmed = text?.trim();
    if (!trimmed) return false;

    const { error } = await supabase
      .from('chat_messages')
      .insert({
        conversation_id: cid,
        sender_id:       userId,
        content:         trimmed,
      });

    if (error) {
      console.error('Error enviando mensaje:', error);
      alert('No se pudo enviar el mensaje: ' + error.message);
      return false;
    }
    return true;
  }, []);

  // ─── Marcar conversación como leída ─────────────────────────────────────
  const markAsRead = useCallback(async (conversationId) => {
    const userId = getCurrentUserId();
    if (!userId || !conversationId) return;

    const now = new Date().toISOString();
    const { error } = await supabase
      .from('chat_reads')
      .upsert({
        conversation_id: conversationId,
        user_id:         userId,
        last_read_at:    now,
      }, { onConflict: 'conversation_id,user_id' });

    if (error) {
      console.error('Error marcando como leída:', error);
      return;
    }

    setReads(prev => ({ ...prev, [conversationId]: now }));
  }, []);

  // ─── Cambiar status de conversación (solo equipo) ───────────────────────
  const updateConversation = useCallback(async (conversationId, changes) => {
    const dbChanges = {};
    if (changes.status    !== undefined) dbChanges.status    = changes.status;
    if (changes.ticketId  !== undefined) dbChanges.ticket_id = changes.ticketId;
    if (changes.subject   !== undefined) dbChanges.subject   = changes.subject;

    const { error } = await supabase
      .from('chat_conversations')
      .update(dbChanges)
      .eq('id', conversationId);

    if (error) {
      console.error('Error actualizando conversación:', error);
      alert('Error: ' + error.message);
      return false;
    }
    await loadConversations();
    return true;
  }, [loadConversations]);

  // ─── Computar conversaciones con metadatos derivados ────────────────────
  const enrichedConversations = conversations.map(c => {
    const lastReadAt = reads[c.id];
    const lastEventAt = c.lastMessageAt || c.createdAt;
    // Aproximación: si el último mensaje es posterior a last_read_at, hay no-leídos.
    // El conteo exacto se puede calcular si hace falta pero esto basta para badge "•".
    const hasUnread = lastEventAt && (!lastReadAt || new Date(lastEventAt) > new Date(lastReadAt));
    return { ...c, hasUnread };
  });

  return {
    conversations: enrichedConversations,
    loading,
    activeId,
    setActiveId,
    messages,
    loadingMessages,
    sendMessage,
    createConversation,
    markAsRead,
    updateConversation,
    currentUserId: getCurrentUserId(),
  };
}
