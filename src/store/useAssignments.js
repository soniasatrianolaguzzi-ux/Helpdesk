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

export function useAssignments() {
  const [categories, setCategories] = useState([]);
  const [assignments, setAssignments] = useState([]);
  const [allUsers, setAllUsers] = useState([]);
  const [workloads, setWorkloads] = useState({}); // { user_id: { tickets, weight } }
  const [loading, setLoading] = useState(true);
  const dataLoadedRef = useRef(false);

  // Cargar todas las categorías
  const loadCategories = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();
    
    const response = await fetch(
      `${supabaseUrl}/rest/v1/categories?is_active=eq.true&select=id,name,area,sort_order&order=area,sort_order`,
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
      setCategories(data || []);
    }
  }, []);

  // Cargar todas las relaciones sub-área <-> responsable
  const loadAssignments = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();
    
    const response = await fetch(
      `${supabaseUrl}/rest/v1/category_responsables?select=id,category_id,user_id,profiles(id,name,email,role)`,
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
      setAssignments(data || []);
    }
  }, []);

  // Cargar todos los usuarios disponibles (admin, tecnico, senior)
  const loadAllUsers = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();
    
    const response = await fetch(
      `${supabaseUrl}/rest/v1/profiles?role=in.(admin,tecnico,senior)&select=id,name,email,role&order=role,name`,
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
      setAllUsers(data || []);
    }
  }, []);

  // Cargar carga de trabajo de cada usuario (tickets activos + peso)
  const loadWorkloads = useCallback(async () => {
    const { data, error } = await supabase
      .from('tickets')
      .select('assigned_to, priority')
      .in('status', ['open', 'in-progress'])
      .not('assigned_to', 'is', null);

    if (error) {
      console.error('Error cargando workloads:', error);
      return;
    }

    // Mapeo de pesos
    const weights = { low: 1, medium: 2, high: 4, critical: 8 };
    
    // Agrupar por user_id
    const result = {};
    data.forEach(t => {
      if (!result[t.assigned_to]) {
        result[t.assigned_to] = { tickets: 0, weight: 0 };
      }
      result[t.assigned_to].tickets += 1;
      result[t.assigned_to].weight += weights[t.priority] || 0;
    });
    
    setWorkloads(result);
  }, []);

  // Cargar todo
  const loadAll = useCallback(async () => {
    setLoading(true);
    await Promise.all([
      loadCategories(),
      loadAssignments(),
      loadAllUsers(),
      loadWorkloads(),
    ]);
    setLoading(false);
  }, [loadCategories, loadAssignments, loadAllUsers, loadWorkloads]);

  // Effect: carga inicial + reintentos
  useEffect(() => {
    let attempts = 0;
    const maxAttempts = 15;

    const loadIfAuthenticated = (source) => {
      if (hasSession() && !dataLoadedRef.current) {
        dataLoadedRef.current = true;
        loadAll();
      }
    };

    loadIfAuthenticated('inicial');

    const retryInterval = setInterval(() => {
      attempts++;
      if (dataLoadedRef.current || attempts >= maxAttempts) {
        clearInterval(retryInterval);
        return;
      }
      loadIfAuthenticated(`reintento ${attempts}`);
    }, 1000);

    const handleSessionReady = () => {
      dataLoadedRef.current = false;
      loadIfAuthenticated('session-ready event');
    };
    window.addEventListener('helpdesk:session-ready', handleSessionReady);

    const handleSessionCleared = () => {
      dataLoadedRef.current = false;
      setCategories([]);
      setAssignments([]);
      setAllUsers([]);
      setWorkloads({});
    };
    window.addEventListener('helpdesk:session-cleared', handleSessionCleared);

    return () => {
      clearInterval(retryInterval);
      window.removeEventListener('helpdesk:session-ready', handleSessionReady);
      window.removeEventListener('helpdesk:session-cleared', handleSessionCleared);
    };
  }, [loadAll]);

  // Agregar un responsable a una sub-área
  const addAssignment = useCallback(async (categoryId, userId) => {
    const { error } = await supabase
      .from('category_responsables')
      .insert({ category_id: categoryId, user_id: userId });

    if (error) {
      console.error('Error agregando responsable:', error);
      if (error.code === '23505') {
        return { ok: false, error: 'Este usuario ya es responsable de esta sub-área.' };
      }
      return { ok: false, error: error.message };
    }

    await loadAssignments();
    return { ok: true };
  }, [loadAssignments]);

  // Eliminar un responsable de una sub-área
  const removeAssignment = useCallback(async (assignmentId) => {
    const { error } = await supabase
      .from('category_responsables')
      .delete()
      .eq('id', assignmentId);

    if (error) {
      console.error('Error eliminando responsable:', error);
      return { ok: false, error: error.message };
    }

    await loadAssignments();
    return { ok: true };
  }, [loadAssignments]);

  return {
    categories,
    assignments,
    allUsers,
    workloads,
    loading,
    addAssignment,
    removeAssignment,
    reload: loadAll,
  };
}