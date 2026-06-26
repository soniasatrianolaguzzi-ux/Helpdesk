// Wrapper de la Edge Function `send-email`.
// Cada función `notifyXxx` es fire-and-forget: si falla, solo loguea — nunca rompe el flujo de UI.

import { supabase } from './supabaseClient.js';

async function invoke(template, to, data) {
  if (!to) return;
  try {
    const { error } = await supabase.functions.invoke('send-email', {
      body: { template, to, data },
    });
    if (error) {
      console.warn(`[email:${template}] falló:`, error.message || error);
    }
  } catch (err) {
    console.warn(`[email:${template}] excepción:`, err?.message || err);
  }
}

export function notifyTicketAssigned({ to, assigneeName, ticketId, subject, priority, requesterName }) {
  return invoke('ticket-assigned', to, { assigneeName, ticketId, subject, priority, requesterName });
}

export function notifyCommentAdded({ to, recipientName, authorName, ticketId, ticketSubject, commentText }) {
  return invoke('comment-added', to, { recipientName, authorName, ticketId, ticketSubject, commentText });
}

export function notifyTicketResolved({ to, requesterName, ticketId, ticketSubject, resolvedBy }) {
  return invoke('ticket-resolved', to, { requesterName, ticketId, ticketSubject, resolvedBy });
}
