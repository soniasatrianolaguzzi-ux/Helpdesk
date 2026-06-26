// Supabase Edge Function: send-email
// Recibe { template, to, data } y manda correo vía SMTP (Outlook / Office 365).
// Usa nodemailer (via npm: specifier de Deno) porque denomailer tiene un bug
// con STARTTLS sobre el runtime actual de Supabase (Deno startTls falla con BadResource).

import nodemailer from "npm:nodemailer@6.9.13";
import { renderTemplate } from "./templates.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

interface SendEmailBody {
  template?: string;
  to?: string | string[];
  data?: Record<string, unknown>;
  // Modo "raw" — útil para tests sin plantilla
  subject?: string;
  html?: string;
  text?: string;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return json({ error: "Method not allowed" }, 405);
  }

  let body: SendEmailBody;
  try {
    body = await req.json();
  } catch {
    return json({ error: "Invalid JSON body" }, 400);
  }

  if (!body.to) {
    return json({ error: "Missing 'to'" }, 400);
  }

  // Resolver plantilla o usar subject/html crudos
  let subject = body.subject ?? "";
  let html = body.html ?? "";
  const text = body.text;

  if (body.template) {
    try {
      const rendered = renderTemplate(body.template, body.data ?? {});
      subject = rendered.subject;
      html = rendered.html;
    } catch (err) {
      return json({ error: `Template error: ${String(err)}` }, 400);
    }
  }

  if (!subject || !html) {
    return json({ error: "Missing subject or html" }, 400);
  }

  const host = Deno.env.get("MAIL_HOST");
  const port = parseInt(Deno.env.get("MAIL_PORT") ?? "587", 10);
  const username = Deno.env.get("MAIL_USERNAME");
  const password = Deno.env.get("MAIL_PASSWORD");
  const fromAddr = Deno.env.get("MAIL_FROM_ADDRESS") ?? username ?? "";
  const fromName = Deno.env.get("MAIL_FROM_NAME") ?? "Tu Casa Mas";

  if (!host || !username || !password) {
    return json({ error: "SMTP no configurado (faltan MAIL_HOST/USERNAME/PASSWORD)" }, 500);
  }

  const transporter = nodemailer.createTransport({
    host,
    port,
    secure: port === 465,        // true para 465 (TLS directo), false para 587 (STARTTLS)
    requireTLS: port !== 465,    // forzar STARTTLS cuando no es 465
    auth: { user: username, pass: password },
    tls: {
      // Office 365 requiere SNI; nodemailer lo arma de host
      minVersion: "TLSv1.2",
    },
  });

  const recipients = Array.isArray(body.to) ? body.to : [body.to];

  try {
    const info = await transporter.sendMail({
      from: `"${fromName}" <${fromAddr}>`,
      to: recipients,
      subject,
      text: text ?? subject,
      html,
    });
    return json({ ok: true, sent: recipients.length, messageId: info.messageId });
  } catch (err: unknown) {
    const msg = err instanceof Error ? err.message : String(err);
    console.error("SMTP send error:", msg);
    return json({ error: `SMTP error: ${msg}` }, 502);
  } finally {
    transporter.close();
  }
});

function json(payload: unknown, status = 200) {
  return new Response(JSON.stringify(payload), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}
