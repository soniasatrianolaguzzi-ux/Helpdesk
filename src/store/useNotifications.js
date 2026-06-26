import { useState, useEffect, useCallback, useRef } from 'react';
import { supabase } from '../lib/supabaseClient.js';

const STORAGE_KEY = 'helpdesk-supabase-auth';

// Helper para obtener el token y la URL/key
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

// Verificar si hay sesión
function hasSession() {
  const stored = localStorage.getItem(STORAGE_KEY);
  if (!stored) return false;
  try {
    const parsed = JSON.parse(stored);
    return !!parsed.access_token;
  } catch {
    return false;
  }
}

// Obtener UUID del usuario actual desde el JWT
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

export function useNotifications() {
  const [notifications, setNotifications] = useState([]);
  const [loading, setLoading] = useState(true);
  const subscriptionRef = useRef(null);
  const dataLoadedRef = useRef(false);

  // ─── Cargar notificaciones ──────────────────────────────────────────────
  const loadNotifications = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();
    const userId = getCurrentUserId();

    if (!userId) {
      console.log('🔔 Sin usuario, no cargo notificaciones');
      setLoading(false);
      return;
    }

    console.log('🔔 Cargando notificaciones para user:', userId);

    try {
      const response = await fetch(
        `${supabaseUrl}/rest/v1/notifications?user_id=eq.${userId}&order=created_at.desc&limit=50`,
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
        console.log('🔔 Notificaciones cargadas:', data.length);
        setNotifications(data || []);
      } else {
        console.error('Error cargando notificaciones:', response.status);
      }
    } catch (err) {
      console.error('Error de red cargando notificaciones:', err);
    } finally {
      setLoading(false);
    }
  }, []);

  // ─── Suscripción Realtime ───────────────────────────────────────────────
  const subscribeRealtime = useCallback(() => {
    const userId = getCurrentUserId();
    if (!userId) return;

    // Limpiar suscripción anterior si existe
    if (subscriptionRef.current) {
      supabase.removeChannel(subscriptionRef.current);
    }

    console.log('📡 Suscribiendo a Realtime de notificaciones...');

    const channel = supabase
      .channel(`notifications:${userId}`)
      .on(
        'postgres_changes',
        {
          event: 'INSERT',
          schema: 'public',
          table: 'notifications',
          filter: `user_id=eq.${userId}`,
        },
        (payload) => {
          console.log('🆕 Nueva notificación recibida en tiempo real:', payload.new);
          setNotifications(prev => [payload.new, ...prev]);
          
          // Reproducir un sonido sutil (opcional)
          // new Audio('/notification.mp3').play().catch(() => {});
        }
      )
      .on(
        'postgres_changes',
        {
          event: 'UPDATE',
          schema: 'public',
          table: 'notifications',
          filter: `user_id=eq.${userId}`,
        },
        (payload) => {
          console.log('🔄 Notificación actualizada:', payload.new);
          setNotifications(prev =>
            prev.map(n => n.id === payload.new.id ? payload.new : n)
          );
        }
      )
      .on(
        'postgres_changes',
        {
          event: 'DELETE',
          schema: 'public',
          table: 'notifications',
          filter: `user_id=eq.${userId}`,
        },
        (payload) => {
          console.log('🗑️ Notificación eliminada:', payload.old);
          setNotifications(prev => prev.filter(n => n.id !== payload.old.id));
        }
      )
      .subscribe((status) => {
        console.log('📡 Estado de suscripción:', status);
      });

    subscriptionRef.current = channel;
  }, []);

  // ─── Marcar UNA notificación como leída ────────────────────────────────
  const markAsRead = useCallback(async (notificationId) => {
    const { error } = await supabase
      .from('notifications')
      .update({ is_read: true, read_at: new Date().toISOString() })
      .eq('id', notificationId);

    if (error) {
      console.error('Error marcando como leída:', error);
      return false;
    }

    // Actualizar localmente (Realtime también lo hará pero queremos respuesta inmediata)
    setNotifications(prev =>
      prev.map(n => n.id === notificationId ? { ...n, is_read: true } : n)
    );
    return true;
  }, []);

  // ─── Marcar TODAS como leídas ──────────────────────────────────────────
  const markAllAsRead = useCallback(async () => {
    const userId = getCurrentUserId();
    if (!userId) return false;

    const { error } = await supabase
      .from('notifications')
      .update({ is_read: true, read_at: new Date().toISOString() })
      .eq('user_id', userId)
      .eq('is_read', false);

    if (error) {
      console.error('Error marcando todas como leídas:', error);
      return false;
    }

    setNotifications(prev => prev.map(n => ({ ...n, is_read: true })));
    return true;
  }, []);

  // ─── Eliminar UNA notificación ─────────────────────────────────────────
  const deleteNotification = useCallback(async (notificationId) => {
    const { error } = await supabase
      .from('notifications')
      .delete()
      .eq('id', notificationId);

    if (error) {
      console.error('Error eliminando notificación:', error);
      return false;
    }

    setNotifications(prev => prev.filter(n => n.id !== notificationId));
    return true;
  }, []);

  // ─── Eliminar TODAS las leídas ─────────────────────────────────────────
  const clearReadNotifications = useCallback(async () => {
    const userId = getCurrentUserId();
    if (!userId) return false;

    const { error } = await supabase
      .from('notifications')
      .delete()
      .eq('user_id', userId)
      .eq('is_read', true);

    if (error) {
      console.error('Error eliminando leídas:', error);
      return false;
    }

    setNotifications(prev => prev.filter(n => !n.is_read));
    return true;
  }, []);

  // ─── Effect: cargar y suscribir cuando hay sesión ──────────────────────
  useEffect(() => {
    let attempts = 0;
    const maxAttempts = 15;

    const loadIfAuthenticated = (source) => {
      if (hasSession() && !dataLoadedRef.current) {
        console.log(`🔔 [${source}] Iniciando carga de notificaciones`);
        dataLoadedRef.current = true;
        loadNotifications();
        subscribeRealtime();
      }
    };

    // Carga inicial
    loadIfAuthenticated('inicial');

    // Reintentos por si la sesión tarda
    const retryInterval = setInterval(() => {
      attempts++;
      if (dataLoadedRef.current || attempts >= maxAttempts) {
        clearInterval(retryInterval);
        return;
      }
      loadIfAuthenticated(`reintento ${attempts}`);
    }, 1000);

    // Escuchar evento de login
    const handleSessionReady = () => {
      console.log('🔔 Evento "session-ready" recibido en useNotifications');
      dataLoadedRef.current = false;
      loadIfAuthenticated('session-ready event');
    };
    window.addEventListener('helpdesk:session-ready', handleSessionReady);

    // Escuchar evento de logout
    const handleSessionCleared = () => {
      console.log('🔔 Evento "session-cleared" recibido en useNotifications');
      dataLoadedRef.current = false;
      setNotifications([]);
      if (subscriptionRef.current) {
        supabase.removeChannel(subscriptionRef.current);
        subscriptionRef.current = null;
      }
    };
    window.addEventListener('helpdesk:session-cleared', handleSessionCleared);

    return () => {
      clearInterval(retryInterval);
      window.removeEventListener('helpdesk:session-ready', handleSessionReady);
      window.removeEventListener('helpdesk:session-cleared', handleSessionCleared);
      if (subscriptionRef.current) {
        supabase.removeChannel(subscriptionRef.current);
      }
    };
  }, [loadNotifications, subscribeRealtime]);

  // Calcular contador de no leídas
  const unreadCount = notifications.filter(n => !n.is_read).length;

  return {
    notifications,
    unreadCount,
    loading,
    markAsRead,
    markAllAsRead,
    deleteNotification,
    clearReadNotifications,
    reload: loadNotifications,
  };
}