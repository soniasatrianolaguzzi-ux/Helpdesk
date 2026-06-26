// Plantillas HTML para correos del helpdesk.
// Cada plantilla devuelve { subject, html } a partir de `data`.

type Data = Record<string, unknown>;

const PRIORITY_LABEL: Record<string, string> = {
  low: "Baja",
  medium: "Media",
  high: "Alta",
  critical: "Crítica",
};

function esc(v: unknown): string {
  return String(v ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function padId(n: unknown): string {
  return "#" + String(n ?? "").padStart(4, "0");
}

function shell(title: string, bodyHtml: string): string {
  return `<!DOCTYPE html>
<html><head><meta charset="utf-8"></head>
<body style="margin:0;padding:0;background:#f1f5f9;font-family:Arial,Helvetica,sans-serif;color:#1e293b;">
  <div style="max-width:560px;margin:32px auto;background:white;border-radius:16px;overflow:hidden;box-shadow:0 1px 3px rgba(0,0,0,0.08);">
    <div style="background:#2563eb;color:white;padding:18px 24px;">
      <h1 style="margin:0;font-size:16px;font-weight:700;letter-spacing:0.3px;">Tu Casa Más · Helpdesk</h1>
    </div>
    <div style="padding:24px;">
      <h2 style="margin:0 0 16px;font-size:18px;color:#0f172a;font-weight:700;">${title}</h2>
      ${bodyHtml}
    </div>
    <div style="padding:14px 24px;border-top:1px solid #e2e8f0;font-size:11px;color:#64748b;text-align:center;">
      Correo automático del sistema de soporte. No respondas a esta dirección.
    </div>
  </div>
</body></html>`;
}

function infoRow(label: string, value: string): string {
  return `<div style="display:flex;padding:6px 0;border-bottom:1px solid #f1f5f9;">
    <div style="min-width:110px;color:#64748b;font-size:13px;">${esc(label)}</div>
    <div style="flex:1;color:#0f172a;font-size:13px;font-weight:600;">${esc(value)}</div>
  </div>`;
}

// ─────────── ticket-assigned ───────────
function ticketAssigned(data: Data) {
  const ticketId = padId(data.ticketId);
  const subject  = `[${ticketId}] Te asignaron un ticket — ${data.subject ?? ""}`;
  const priority = PRIORITY_LABEL[String(data.priority ?? "medium")] ?? String(data.priority);
  const body = `
    <p style="margin:0 0 14px;font-size:14px;line-height:1.6;">
      Hola ${esc(data.assigneeName ?? "")}, te asignamos un nuevo ticket en el sistema de soporte.
    </p>
    <div style="background:#f8fafc;border:1px solid #e2e8f0;border-radius:10px;padding:14px 18px;margin:14px 0;">
      ${infoRow("Folio", ticketId)}
      ${infoRow("Asunto", String(data.subject ?? ""))}
      ${infoRow("Solicitante", String(data.requesterName ?? ""))}
      ${infoRow("Prioridad", priority)}
    </div>
    <p style="margin:14px 0 0;font-size:13px;color:#475569;">Ingresa al sistema para revisar el detalle y darle seguimiento.</p>
  `;
  return { subject, html: shell("Ticket asignado", body) };
}

// ─────────── comment-added ───────────
function commentAdded(data: Data) {
  const ticketId = padId(data.ticketId);
  const subject  = `[${ticketId}] Nuevo comentario — ${data.ticketSubject ?? ""}`;
  const body = `
    <p style="margin:0 0 14px;font-size:14px;line-height:1.6;">
      Hola ${esc(data.recipientName ?? "")}, hay un nuevo comentario en el ticket <b>${ticketId}</b>.
    </p>
    <div style="background:#f8fafc;border:1px solid #e2e8f0;border-radius:10px;padding:14px 18px;margin:14px 0;">
      ${infoRow("Asunto", String(data.ticketSubject ?? ""))}
      ${infoRow("De", String(data.authorName ?? ""))}
    </div>
    <div style="background:#eff6ff;border-left:3px solid #2563eb;padding:12px 16px;margin:14px 0;border-radius:6px;font-size:14px;line-height:1.6;white-space:pre-wrap;color:#1e293b;">
      ${esc(data.commentText ?? "")}
    </div>
  `;
  return { subject, html: shell("Nuevo comentario", body) };
}

// ─────────── ticket-resolved ───────────
function ticketResolved(data: Data) {
  const ticketId = padId(data.ticketId);
  const subject  = `[${ticketId}] Tu ticket fue resuelto — ${data.ticketSubject ?? ""}`;
  const body = `
    <p style="margin:0 0 14px;font-size:14px;line-height:1.6;">
      Hola ${esc(data.requesterName ?? "")}, tu ticket fue marcado como <b>resuelto</b>.
    </p>
    <div style="background:#f8fafc;border:1px solid #e2e8f0;border-radius:10px;padding:14px 18px;margin:14px 0;">
      ${infoRow("Folio", ticketId)}
      ${infoRow("Asunto", String(data.ticketSubject ?? ""))}
      ${data.resolvedBy ? infoRow("Resuelto por", String(data.resolvedBy)) : ""}
    </div>
    <p style="margin:14px 0 0;font-size:13px;color:#475569;">
      Si la solución no funcionó, abre el ticket en el sistema y déjanos un comentario para reabrirlo.
    </p>
  `;
  return { subject, html: shell("Ticket resuelto", body) };
}

const TEMPLATES: Record<string, (d: Data) => { subject: string; html: string }> = {
  "ticket-assigned": ticketAssigned,
  "comment-added":   commentAdded,
  "ticket-resolved": ticketResolved,
};

export function renderTemplate(name: string, data: Data) {
  const fn = TEMPLATES[name];
  if (!fn) throw new Error(`Unknown template: ${name}`);
  return fn(data);
}
