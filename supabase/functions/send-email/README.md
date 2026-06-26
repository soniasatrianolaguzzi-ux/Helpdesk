# Edge Function: send-email

Envía correos transaccionales vía SMTP de Outlook.

## Plantillas disponibles

| Template | Cuándo se dispara |
|---|---|
| `ticket-assigned` | Ticket creado/reasignado → email al técnico asignado |
| `comment-added`   | Comentario público en ticket → email a la contraparte |
| `ticket-resolved` | Ticket pasa a status `resolved` → email al solicitante |

## Setup (una vez por entorno)

### 1. Activar SMTP AUTH en Outlook

Para que la cuenta `red@tucasamas.com` pueda enviar por SMTP necesita:

- **Microsoft 365 Admin Center** → Usuarios → `red@tucasamas.com` → pestaña **Correo** → **Administrar aplicaciones de correo electrónico** → activar **SMTP autenticado**.
- Si la cuenta tiene **MFA** (autenticación multifactor), crear una **contraseña de aplicación** desde *Mi cuenta → Seguridad → Contraseñas de aplicación*. Esa es la que se usa abajo, no la contraseña normal.

### 2. Guardar secrets en Supabase

Desde la raíz del repo:

```bash
supabase secrets set \
  MAIL_HOST=smtp.outlook.com \
  MAIL_PORT=587 \
  MAIL_USERNAME=red@tucasamas.com \
  MAIL_PASSWORD='<TU_PASSWORD_AQUI>' \
  MAIL_FROM_ADDRESS=red@tucasamas.com \
  MAIL_FROM_NAME='Tu Casa Mas'
```

> ⚠️ Las comillas simples alrededor del password evitan que la shell expanda caracteres especiales (`$`, `!`, etc.).

### 3. Deploy de la función

```bash
supabase functions deploy send-email
```

### 4. Probar el envío (sin pasar por el front)

```bash
supabase functions invoke send-email --body '{
  "template": "ticket-assigned",
  "to": "tu-correo@tucasamas.com",
  "data": {
    "assigneeName": "Yasser",
    "ticketId": 42,
    "subject": "Internet caído piso 3",
    "priority": "high",
    "requesterName": "Carlos Ruiz"
  }
}'
```

Debe responder `{"ok":true,"sent":1}` y llegar el correo. Si falla, revisar `supabase functions logs send-email`.

## Errores comunes

| Error | Causa | Fix |
|---|---|---|
| `535 5.7.139 Authentication unsuccessful` | SMTP AUTH no está activado, o se está usando contraseña normal con MFA | Activar SMTP AUTH y/o usar contraseña de aplicación |
| `Connection timeout` | Firewall del entorno bloquea 587 | Improbable en Edge Functions (corre en infra de Supabase) |
| `MAIL_HOST/USERNAME/PASSWORD no configurado` | Faltan secrets | Ejecutar paso 2 |

## Disparo (modo actual: Opción A — desde el front-end)

El front llama a la función desde `src/lib/emailService.js`. Si quieres desactivar emails temporalmente, comenta las llamadas en `src/store/useTickets.js` (`notifyTicketAssigned`, `notifyCommentAdded`, `notifyTicketResolved`). Próxima iteración: mover el disparo a triggers de BD con `pg_net` (Opción B) para que sea infalible.
