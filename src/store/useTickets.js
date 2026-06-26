import { useState, useEffect, useCallback, useRef } from 'react';
import { supabase } from '../lib/supabaseClient.js';
import { notifyTicketAssigned, notifyCommentAdded, notifyTicketResolved } from '../lib/emailService.js';

const STORAGE_KEY = 'helpdesk-supabase-auth';

const MIME_BY_EXT = {
  png:   'image/png',
  jpg:   'image/jpeg',
  jpeg:  'image/jpeg',
  jfif:  'image/jpeg',
  pjp:   'image/jpeg',
  pjpeg: 'image/jpeg',
  pdf:   'application/pdf',
  doc:   'application/msword',
  docx:  'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  xls:   'application/vnd.ms-excel',
  xlsx:  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  txt:   'text/plain',
};

function resolveMimeType(file) {
  const declared = (file.type || '').toLowerCase();
  if (declared && declared !== 'application/octet-stream') return declared;
  const ext = file.name.split('.').pop()?.toLowerCase();
  return MIME_BY_EXT[ext] || declared || 'application/octet-stream';
}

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

function mapTicketFromDb(t) {
  return {
    id: t.id,
    requesterId: t.requester_id,
    name: t.requester_name,
    email: t.requester_email,
    phone: t.requester_phone || '',
    subject: t.subject,
    description: t.description,
    status: t.status,
    priority: t.priority,
    impact: t.impact,
    urgency: t.urgency,
    slaResponseDueAt:    t.sla_response_due_at,
    slaResolveDueAt:     t.sla_resolve_due_at,
    firstResponseAt:     t.first_response_at,
    slaResponseBreached: t.sla_response_breached,
    slaResolveBreached:  t.sla_resolve_breached,
    reportType: t.area,
    category: t.categories?.name || '',
    category_id: t.category_id,
    asset: t.assigned_to_name || '',
    assigned_to: t.assigned_to || null,
    createdAt: t.created_at,
    updatedAt: t.updated_at,
    resolvedAt: t.resolved_at,
    comments: (t.ticket_comments || []).map(c => ({
      id: c.id,
      author: c.author_name,
      text: c.content,
      internal: c.is_internal,
      createdAt: c.created_at,
    })),
    attachments: (t.ticket_attachments || []).map(a => ({
      id: a.id,
      name: a.file_name,
      size: a.file_size,
      mimeType: a.mime_type,
      storagePath: a.storage_path,
    })),
  };
}

export function useTickets() {
  const [tickets, setTickets] = useState([]);
  const [loading, setLoading] = useState(true);
  const [responsables, setResponsables] = useState([]);
  const dataLoadedRef = useRef(false);

  const loadResponsables = useCallback(async () => {
    const { supabaseUrl, supabaseAnonKey, token } = getSupabaseAuth();
    
    console.log('📡 Llamando endpoint de responsables...');
    
    try {
      const response = await fetch(
        `${supabaseUrl}/rest/v1/profiles?role=in.(tecnico,senior,admin)&select=id,name,email,role&order=role,name`,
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
        console.log('👥 Responsables cargados:', data.length, data);
        setResponsables(data || []);
      } else {
        const errorText = await response.text();
        console.error('Error cargando responsables:', response.status, errorText);
      }
    } catch (err) {
      console.error('Error de red cargando responsables:', err);
    }
  }, []);

  const loadTickets = useCallback(async () => {
    setLoading(true);
    const { data, error } = await supabase
      .from('tickets')
      .select(`
        *,
        categories (name),
        ticket_comments (*),
        ticket_attachments (*)
      `)
      .order('created_at', { ascending: false });

    if (error) {
      console.error('Error cargando tickets:', error);
      setLoading(false);
      return;
    }

    const mapped = data.map(mapTicketFromDb);
    setTickets(mapped);
    setLoading(false);
  }, []);

  const loadIfAuthenticated = useCallback((source) => {
    const sessionExists = hasSession();
    console.log(`🔍 [${source}] ¿Hay sesión?`, sessionExists, '- ya cargado?', dataLoadedRef.current);
    
    if (sessionExists && !dataLoadedRef.current) {
      console.log('🔄 Cargando tickets y responsables...');
      dataLoadedRef.current = true;
      loadTickets();
      loadResponsables();
    }
  }, [loadTickets, loadResponsables]);

  useEffect(() => {
    let attempts = 0;
    const maxAttempts = 15;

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
      console.log('🎉 Evento "session-ready" recibido en useTickets');
      dataLoadedRef.current = false;
      loadIfAuthenticated('session-ready event');
    };
    window.addEventListener('helpdesk:session-ready', handleSessionReady);

    const handleSessionCleared = () => {
      console.log('🧹 Evento "session-cleared" recibido en useTickets');
      dataLoadedRef.current = false;
      setTickets([]);
      setResponsables([]);
    };
    window.addEventListener('helpdesk:session-cleared', handleSessionCleared);

    const handleStorageChange = (e) => {
      if (e.key && (e.key === STORAGE_KEY || e.key.includes('-auth-token'))) {
        console.log('🔄 Detectado cambio de sesión en otra pestaña');
        if (e.newValue === null) {
          dataLoadedRef.current = false;
          setTickets([]);
          setResponsables([]);
        } else {
          dataLoadedRef.current = false;
          loadIfAuthenticated('storage event');
        }
      }
    };
    window.addEventListener('storage', handleStorageChange);

    return () => {
      clearInterval(retryInterval);
      window.removeEventListener('helpdesk:session-ready', handleSessionReady);
      window.removeEventListener('helpdesk:session-cleared', handleSessionCleared);
      window.removeEventListener('storage', handleStorageChange);
    };
  }, [loadIfAuthenticated]);

  const uploadAttachments = async (ticketId, files) => {
    if (!files || files.length === 0) return { ok: true };

    const { token } = getSupabaseAuth();
    let uploaderId = null;
    try {
      const payload = JSON.parse(atob(token.split('.')[1]));
      uploaderId = payload.sub;
    } catch {}

    const uploaded = [];
    const failed = [];

    for (const file of files) {
      const timestamp = Date.now();
      const safeName = file.name.replace(/[^\w.\-]/g, '_');
      const storagePath = `tickets/${ticketId}/${timestamp}_${safeName}`;
      const contentType = resolveMimeType(file);

      try {
        const { error: uploadError } = await supabase.storage
          .from('ticket-attachments')
          .upload(storagePath, file, {
            cacheControl: '3600',
            upsert: false,
            contentType,
          });

        if (uploadError) {
          console.error('Error subiendo archivo:', file.name, uploadError);
          failed.push(file.name);
          continue;
        }

        const { error: dbError } = await supabase.from('ticket_attachments').insert({
          ticket_id: ticketId,
          file_name: file.name,
          file_size: file.size,
          mime_type: contentType,
          storage_path: storagePath,
          uploaded_by: uploaderId,
        });

        if (dbError) {
          console.error('Error registrando archivo en BD:', dbError);
          await supabase.storage.from('ticket-attachments').remove([storagePath]);
          failed.push(file.name);
          continue;
        }

        uploaded.push(file.name);
      } catch (err) {
        console.error('Error inesperado:', err);
        failed.push(file.name);
      }
    }

    return { ok: failed.length === 0, uploaded, failed };
  };

  // 🆕 Crear ticket con auto-asignación inteligente
  const addTicket = useCallback(async (data) => {
    const { data: authData } = await supabase.auth.getUser();
    
    let finalAssignedTo = data.assigned_to;
    let assignedToName = null;
    let wasAutoAssigned = false;

    // Si no hay responsable seleccionado, auto-asignar al menos cargado
    if (!finalAssignedTo && data.category_id) {
      console.log('🤖 Auto-asignación: buscando responsable menos cargado para sub-área', data.category_id);
      
      try {
        const { data: autoUserId, error: rpcError } = await supabase
          .rpc('get_least_loaded_responsable', { p_category_id: data.category_id });
        
        if (rpcError) {
          console.error('❌ Error en auto-asignación:', rpcError);
        } else if (autoUserId) {
          finalAssignedTo = autoUserId;
          wasAutoAssigned = true;
          
          // Buscar el nombre. Primero en la lista local de responsables.
          let resp = responsables.find(r => r.id === autoUserId);
          if (!resp) {
            // Fallback: buscar en la BD
            const { data: profileData } = await supabase
              .from('profiles')
              .select('name')
              .eq('id', autoUserId)
              .single();
            resp = profileData;
          }
          assignedToName = resp?.name || null;
          console.log('✅ Auto-asignado a:', assignedToName);
        } else {
          console.log('⚠️ No se encontró responsable para esta sub-área. Asignando a admin por default.');
          // Default: si no hay responsables configurados, asignar al admin (Sonia)
          const { data: adminData } = await supabase
            .from('profiles')
            .select('id, name')
            .eq('role', 'admin')
            .limit(1)
            .single();
          if (adminData) {
            finalAssignedTo = adminData.id;
            assignedToName = adminData.name;
            wasAutoAssigned = true;
          }
        }
      } catch (err) {
        console.error('Error inesperado en auto-asignación:', err);
      }
    } else if (finalAssignedTo) {
      // Asignación manual: buscar nombre del responsable seleccionado
      const resp = responsables.find(r => r.id === finalAssignedTo);
      assignedToName = resp?.name || null;
    }
    
    const { data: newTicket, error } = await supabase
      .from('tickets')
      .insert({
        subject: data.subject,
        description: data.description,
        status: 'open',
        priority: data.priority,
        impact: data.impact,
        urgency: data.urgency,
        area: data.reportType,
        category_id: data.category_id || null,
        requester_id: authData?.user?.id || null,
        requester_name: data.name,
        requester_email: data.email,
        requester_phone: data.phone || null,
        assigned_to: finalAssignedTo || null,
        assigned_to_name: assignedToName,
      })
      .select()
      .single();

    if (error) {
      console.error('Error creando ticket:', error);
      alert('Error al crear ticket: ' + error.message);
      return;
    }

    if (data.files && data.files.length > 0) {
      const result = await uploadAttachments(newTicket.id, data.files);
      if (!result.ok) {
        alert(`Ticket creado, pero algunos archivos fallaron: ${result.failed.join(', ')}`);
      }
    }

    // Email al asignado (si hay y no es el mismo que el solicitante)
    if (finalAssignedTo && finalAssignedTo !== authData?.user?.id) {
      const assignee = responsables.find(r => r.id === finalAssignedTo);
      if (assignee?.email) {
        notifyTicketAssigned({
          to: assignee.email,
          assigneeName: assignee.name,
          ticketId: newTicket.id,
          subject: data.subject,
          priority: data.priority,
          requesterName: data.name,
        });
      }
    }

    await loadTickets();

    // Devolver info útil para mostrar mensaje en el toast
    return {
      autoAssigned: wasAutoAssigned,
      assignedToName: assignedToName
    };
  }, [loadTickets, responsables]);

  const updateTicket = useCallback(async (id, changes) => {
    const dbChanges = {};
    if (changes.status !== undefined) dbChanges.status = changes.status;
    if (changes.priority !== undefined) dbChanges.priority = changes.priority;
    if (changes.impact !== undefined)   dbChanges.impact  = changes.impact;
    if (changes.urgency !== undefined)  dbChanges.urgency = changes.urgency;

    if (changes.assigned_to !== undefined) {
      dbChanges.assigned_to = changes.assigned_to || null;
      const resp = responsables.find(r => r.id === changes.assigned_to);
      dbChanges.assigned_to_name = resp?.name || null;
    }

    if (changes.asset !== undefined && changes.assigned_to === undefined) {
      dbChanges.assigned_to_name = changes.asset || null;
      const resp = responsables.find(r => r.name === changes.asset);
      dbChanges.assigned_to = resp?.id || null;
    }

    // Snapshot del ticket antes del update para comparar transiciones
    const oldTicket = tickets.find(t => t.id === id);

    const { error } = await supabase
      .from('tickets')
      .update(dbChanges)
      .eq('id', id);

    if (error) {
      console.error('Error actualizando ticket:', error);
      alert('Error al actualizar: ' + error.message);
      return;
    }

    // Email: reasignación de ticket
    if (
      dbChanges.assigned_to &&
      dbChanges.assigned_to !== oldTicket?.assigned_to
    ) {
      const assignee = responsables.find(r => r.id === dbChanges.assigned_to);
      if (assignee?.email && oldTicket) {
        notifyTicketAssigned({
          to: assignee.email,
          assigneeName: assignee.name,
          ticketId: id,
          subject: oldTicket.subject,
          priority: oldTicket.priority,
          requesterName: oldTicket.name,
        });
      }
    }

    // Email: ticket resuelto → notificar al solicitante
    if (
      dbChanges.status === 'resolved' &&
      oldTicket?.status !== 'resolved' &&
      oldTicket?.email
    ) {
      const { data: authData } = await supabase.auth.getUser();
      let resolvedByName = null;
      if (authData?.user?.id) {
        resolvedByName = responsables.find(r => r.id === authData.user.id)?.name || null;
      }
      notifyTicketResolved({
        to: oldTicket.email,
        requesterName: oldTicket.name,
        ticketId: id,
        ticketSubject: oldTicket.subject,
        resolvedBy: resolvedByName,
      });
    }

    await loadTickets();
  }, [loadTickets, responsables, tickets]);

  const deleteTicket = useCallback(async (id) => {
    const { data: attachments } = await supabase
      .from('ticket_attachments')
      .select('storage_path')
      .eq('ticket_id', id);

    if (attachments && attachments.length > 0) {
      const paths = attachments.map(a => a.storage_path);
      await supabase.storage.from('ticket-attachments').remove(paths);
    }

    const { error } = await supabase
      .from('tickets')
      .delete()
      .eq('id', id);

    if (error) {
      console.error('Error eliminando ticket:', error);
      alert('Error al eliminar: ' + error.message);
      return;
    }

    await loadTickets();
  }, [loadTickets]);

  const addComment = useCallback(async (ticketId, comment) => {
    const { data: authData } = await supabase.auth.getUser();
    const authorId = authData?.user?.id || null;

    const { error } = await supabase
      .from('ticket_comments')
      .insert({
        ticket_id: ticketId,
        author_id: authorId,
        author_name: comment.author,
        content: comment.text,
        is_internal: comment.internal || false,
      });

    if (error) {
      console.error('Error agregando comentario:', error);
      alert('Error al comentar: ' + error.message);
      return;
    }

    // Email del comentario público:
    //   - Si el autor es el solicitante → avisar al asignado
    //   - Si el autor es del equipo     → avisar al solicitante
    if (!comment.internal) {
      const ticket = tickets.find(t => t.id === ticketId);
      if (ticket) {
        const authorIsRequester = authorId && authorId === ticket.requesterId;

        if (authorIsRequester && ticket.assigned_to) {
          const assignee = responsables.find(r => r.id === ticket.assigned_to);
          if (assignee?.email) {
            notifyCommentAdded({
              to: assignee.email,
              recipientName: assignee.name,
              authorName: comment.author,
              ticketId,
              ticketSubject: ticket.subject,
              commentText: comment.text,
            });
          }
        } else if (!authorIsRequester && ticket.email) {
          notifyCommentAdded({
            to: ticket.email,
            recipientName: ticket.name,
            authorName: comment.author,
            ticketId,
            ticketSubject: ticket.subject,
            commentText: comment.text,
          });
        }
      }
    }

    await loadTickets();
  }, [loadTickets, tickets, responsables]);

  const getAttachmentUrl = async (storagePath) => {
    const { data, error } = await supabase.storage
      .from('ticket-attachments')
      .createSignedUrl(storagePath, 3600);

    if (error) {
      console.error('Error generando URL:', error);
      return null;
    }
    return data.signedUrl;
  };

  const deleteAttachment = useCallback(async (attachmentId, storagePath) => {
    const { error: storageError } = await supabase.storage
      .from('ticket-attachments')
      .remove([storagePath]);

    if (storageError) {
      console.error('Error borrando archivo del bucket:', storageError);
    }

    const { error: dbError } = await supabase
      .from('ticket_attachments')
      .delete()
      .eq('id', attachmentId);

    if (dbError) {
      console.error('Error borrando registro:', dbError);
      alert('Error al eliminar archivo: ' + dbError.message);
      return;
    }

    await loadTickets();
  }, [loadTickets]);

  return { 
    tickets, 
    loading, 
    responsables,
    addTicket, 
    updateTicket, 
    deleteTicket, 
    addComment,
    getAttachmentUrl,
    deleteAttachment,
  };
}