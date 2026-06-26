import { useState, useCallback, useEffect } from 'react';
import { supabase } from '../lib/supabaseClient.js';

const SESSION_KEY = 'helpdesk_session';
const SUPABASE_STORAGE_KEY = 'helpdesk-supabase-auth';

export function useAuth() {
  const [user, setUser] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem(SESSION_KEY));
    } catch {
      return null;
    }
  });

  async function fetchProfile(userId, accessToken = null) {
    const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
    const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

    let token = accessToken;
    if (!token) {
      try {
        const session = await Promise.race([
          supabase.auth.getSession(),
          new Promise((_, reject) => setTimeout(() => reject(new Error('Timeout')), 2000))
        ]);
        token = session?.data?.session?.access_token;
      } catch {
        const stored = localStorage.getItem(SUPABASE_STORAGE_KEY);
        if (stored) {
          try {
            const parsed = JSON.parse(stored);
            token = parsed.access_token;
          } catch {}
        }
      }
    }

    try {
      const response = await fetch(
        `${supabaseUrl}/rest/v1/profiles?id=eq.${userId}&select=*`,
        {
          headers: {
            'apikey': supabaseAnonKey,
            'Authorization': `Bearer ${token || supabaseAnonKey}`,
            'Accept': 'application/json',
          },
        }
      );

      if (!response.ok) {
        console.error('Error al obtener perfil:', response.status);
        return null;
      }

      const data = await response.json();
      return data && data.length > 0 ? data[0] : null;
    } catch (err) {
      console.error('Error de red al obtener perfil:', err);
      return null;
    }
  }

  useEffect(() => {
    supabase.auth.getSession().then(async ({ data: { session } }) => {
      if (session?.user) {
        const profile = await fetchProfile(session.user.id, session.access_token);
        if (profile) {
          const sessionData = {
            id: profile.id,
            name: profile.name,
            email: profile.email,
            role: profile.role,
          };
          localStorage.setItem(SESSION_KEY, JSON.stringify(sessionData));
          setUser(sessionData);
          window.dispatchEvent(new Event('helpdesk:session-ready'));
        }
      }
    });

    const { data: listener } = supabase.auth.onAuthStateChange(async (_event, session) => {
      if (session?.user) {
        const profile = await fetchProfile(session.user.id, session.access_token);
        if (profile) {
          const sessionData = {
            id: profile.id,
            name: profile.name,
            email: profile.email,
            role: profile.role,
          };
          localStorage.setItem(SESSION_KEY, JSON.stringify(sessionData));
          setUser(sessionData);
          window.dispatchEvent(new Event('helpdesk:session-ready'));
        }
      } else {
        localStorage.removeItem(SESSION_KEY);
        setUser(null);
      }
    });

    return () => listener.subscription.unsubscribe();
  }, []);

  // ✅ LOGIN USANDO FETCH DIRECTO
  const login = useCallback(async (email, password) => {
    console.log('🟢 LOGIN: iniciando');
    const normalizedEmail = email.toLowerCase().trim();

    const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
    const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

    let authData;
    try {
      const response = await fetch(`${supabaseUrl}/auth/v1/token?grant_type=password`, {
        method: 'POST',
        headers: {
          'apikey': supabaseAnonKey,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          email: normalizedEmail,
          password: password,
        }),
      });

      authData = await response.json();
      console.log('🟢 LOGIN: respuesta recibida');

      if (!response.ok || authData.error_code) {
        console.log('🟢 LOGIN: credenciales rechazadas');
        return {
          ok: false,
          fieldErrors: {},
          formError: 'Correo o contrasena incorrectos.',
        };
      }
    } catch (err) {
      console.log('🟢 LOGIN: error de red:', err.message);
      return {
        ok: false,
        fieldErrors: {},
        formError: 'Error de conexion. Intenta de nuevo.',
      };
    }

    console.log('🟢 LOGIN: estableciendo sesión (con timeout)');
    try {
      await Promise.race([
        supabase.auth.setSession({
          access_token: authData.access_token,
          refresh_token: authData.refresh_token,
        }),
        new Promise((_, reject) =>
          setTimeout(() => reject(new Error('Timeout setSession')), 3000)
        )
      ]);
      console.log('🟢 LOGIN: sesión establecida');
    } catch (err) {
      console.log('🟢 LOGIN: setSession timeout, continuando con guardado manual');

      const supabaseAuthData = {
        access_token: authData.access_token,
        refresh_token: authData.refresh_token,
        expires_at: authData.expires_at,
        expires_in: authData.expires_in,
        token_type: authData.token_type || 'bearer',
        user: authData.user,
      };

      // ✨ Usar la clave personalizada configurada en supabaseClient.js
      localStorage.setItem(
        SUPABASE_STORAGE_KEY,
        JSON.stringify(supabaseAuthData)
      );
    }

    console.log('🟢 LOGIN: cargando perfil');
    const profile = await fetchProfile(authData.user.id, authData.access_token);

    if (!profile) {
      console.log('🟢 LOGIN: no se encontró perfil');
      return {
        ok: false,
        fieldErrors: {},
        formError: 'No se pudo cargar el perfil del usuario.',
      };
    }

    const session = {
      id: profile.id,
      name: profile.name,
      email: profile.email,
      role: profile.role,
    };
    localStorage.setItem(SESSION_KEY, JSON.stringify(session));
    setUser(session);
    console.log('🟢 LOGIN: completado con éxito');

    // ✨ Disparar evento para que useTickets recargue datos
    window.dispatchEvent(new Event('helpdesk:session-ready'));
    console.log('📢 Evento "session-ready" disparado');

    return { ok: true, fieldErrors: {}, formError: '' };
  }, []);

  const register = useCallback(async (name, email, password) => {
    const normalizedEmail = email.toLowerCase().trim();

    const { data, error } = await supabase.auth.signUp({
      email: normalizedEmail,
      password,
    });

    if (error) {
      return {
        ok: false,
        fieldErrors: {},
        formError: error.message,
      };
    }

    const { error: profileError } = await supabase.from('profiles').insert({
      id: data.user.id,
      name: name.trim(),
      email: normalizedEmail,
      role: 'user',
    });

    if (profileError) {
      return {
        ok: false,
        fieldErrors: {},
        formError: 'No se pudo crear el perfil: ' + profileError.message,
      };
    }

    const session = {
      id: data.user.id,
      name: name.trim(),
      email: normalizedEmail,
      role: 'user',
    };
    localStorage.setItem(SESSION_KEY, JSON.stringify(session));
    setUser(session);

    window.dispatchEvent(new Event('helpdesk:session-ready'));

    return {
      ok: true,
      nextStepMessage: 'Cuenta creada correctamente. Te estamos llevando a tu panel.',
      fieldErrors: {},
      formError: '',
    };
  }, []);

  // ✅ LOGOUT CON TIMEOUT
  const logout = useCallback(async () => {
    console.log('🔵 PASO 8: logout de useAuth inició');

    try {
      await Promise.race([
        supabase.auth.signOut({ scope: 'local' }),
        new Promise((_, reject) =>
          setTimeout(() => reject(new Error('Timeout')), 3000)
        )
      ]);
      console.log('🔵 PASO 9: signOut completado');
    } catch (error) {
      console.log('🔵 PASO 9: signOut se colgó o falló, continuando:', error.message);
    }

    localStorage.removeItem(SESSION_KEY);
    console.log('🔵 PASO 10: SESSION_KEY limpiado');

    // ✨ Limpiar token con la clave personalizada
    localStorage.removeItem(SUPABASE_STORAGE_KEY);
    console.log('🔵 PASO 10b: limpiado token Supabase:', SUPABASE_STORAGE_KEY);

    // Por seguridad, también limpiar cualquier otra clave de Supabase que quedara
    Object.keys(localStorage).forEach(key => {
      if (key.startsWith('sb-')) {
        localStorage.removeItem(key);
        console.log('🔵 PASO 10c: limpiado token legacy:', key);
      }
    });

    setUser(null);
    console.log('🔵 PASO 11: setUser(null) ejecutado');

    // Notificar logout
    window.dispatchEvent(new Event('helpdesk:session-cleared'));
  }, []);

  // ────────────────────────────────────────────────────────────────────────
  // ADMIN: gestion de usuarios
  // ────────────────────────────────────────────────────────────────────────

  const createUser = useCallback(async (name, email, password, role = 'user') => {
    const normalizedEmail = email.toLowerCase().trim();

    const { data: { session: adminSession } } = await supabase.auth.getSession();
    if (!adminSession) {
      return { ok: false, error: 'No hay sesion activa de admin.' };
    }

    const { data, error } = await supabase.auth.signUp({
      email: normalizedEmail,
      password,
    });

    if (error) {
      await supabase.auth.setSession({
        access_token: adminSession.access_token,
        refresh_token: adminSession.refresh_token,
      });
      return { ok: false, error: error.message };
    }

    await supabase.auth.setSession({
      access_token: adminSession.access_token,
      refresh_token: adminSession.refresh_token,
    });

    const { error: profileError } = await supabase.from('profiles').insert({
      id: data.user.id,
      name: name.trim(),
      email: normalizedEmail,
      role,
    });

    if (profileError) {
      return { ok: false, error: 'Usuario creado pero error al crear perfil: ' + profileError.message };
    }

    return { ok: true };
  }, []);

  const listUsers = useCallback(async () => {
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .order('name', { ascending: true });

    if (error) {
      return { ok: false, error: error.message, users: [] };
    }
    return { ok: true, users: data };
  }, []);

  const updateUserRole = useCallback(async (userId, newRole) => {
    const { error } = await supabase
      .from('profiles')
      .update({ role: newRole })
      .eq('id', userId);

    if (error) {
      return { ok: false, error: error.message };
    }
    return { ok: true };
  }, []);

  const deleteUser = useCallback(async (userId) => {
    const { error } = await supabase
      .from('profiles')
      .delete()
      .eq('id', userId);

    if (error) {
      return { ok: false, error: error.message };
    }
    return { ok: true };
  }, []);

  return {
    user,
    login,
    register,
    logout,
    createUser,
    listUsers,
    updateUserRole,
    deleteUser,
  };
}