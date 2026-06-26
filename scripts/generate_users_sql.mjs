import 'dotenv/config';
import sql from 'mssql';
import fs from 'node:fs/promises';
import path from 'node:path';
import { randomUUID } from 'node:crypto';

const config = {
  server: process.env.SQLSERVER_HOST_CENTRAL,
  database: process.env.SQLSERVER_DATABASE_CENTRAL,
  user: process.env.SQLSERVER_USER_CENTRAL,
  password: process.env.SQLSERVER_PASSWORD_CENTRAL,
  options: { encrypt: false, trustServerCertificate: true },
  connectionTimeout: 8000,
  requestTimeout: 30000,
};

function escSql(value) {
  if (value === null || value === undefined) return 'NULL';
  if (typeof value === 'boolean') return value ? 'TRUE' : 'FALSE';
  return `'${String(value).replace(/'/g, "''")}'`;
}

function normalizeBcrypt(hash) {
  if (typeof hash !== 'string') return hash;
  if (hash.startsWith('$2y$')) return '$2a$' + hash.slice(4);
  return hash;
}

async function main() {
  const pool = await sql.connect(config);
  const result = await pool.request().query(
    `SELECT id, name, email, password, active, email_verified_at, created_at
     FROM [users]
     ORDER BY id`,
  );
  await pool.close();

  const rows = result.recordset;
  console.log(`Leídos ${rows.length} usuarios de SQL Server.`);

  const lines = [];
  lines.push('-- Importación de usuarios desde red_central.dbo.users');
  lines.push('-- Genera UUID por usuario, inserta en auth.users + auth.identities');
  lines.push('-- El trigger on_auth_user_created creará el row en public.profiles');
  lines.push('-- Idempotente: usa ON CONFLICT (email) DO NOTHING');
  lines.push('');
  lines.push('BEGIN;');
  lines.push('');

  let inserted = 0;
  let skipped = 0;
  for (const r of rows) {
    if (!r.email || !r.password) {
      skipped++;
      continue;
    }
    const email = String(r.email).trim().toLowerCase();
    const name = (r.name || email.split('@')[0]).trim();
    const pwd = normalizeBcrypt(r.password);
    const isActive = r.active === true || r.active === 1;
    const uid = randomUUID();
    const meta = JSON.stringify({ name, role: 'user' }).replace(/'/g, "''");
    const appMeta = `{"provider":"email","providers":["email"]}`;

    lines.push(`-- ${name} <${email}> active=${isActive}`);
    lines.push(`WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '${uid}', 'authenticated', 'authenticated', ${escSql(email)},
    ${escSql(pwd)}, now(),
    ${escSql(appMeta)}::jsonb, ${escSql(meta)}::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = ${escSql(email)} AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;`);
    if (!isActive) {
      lines.push(`UPDATE public.profiles SET is_active = FALSE WHERE id = '${uid}';`);
    }
    lines.push('');
    inserted++;
  }

  lines.push('COMMIT;');
  lines.push(`-- Total: ${rows.length} | A insertar: ${inserted} | Saltados (sin email/password): ${skipped}`);

  const outDir = path.resolve('scripts');
  await fs.mkdir(outDir, { recursive: true });
  const outFile = path.join(outDir, 'import_users.sql');
  await fs.writeFile(outFile, lines.join('\n'), 'utf8');
  console.log(`Escrito: ${outFile} (${inserted} usuarios, ${skipped} saltados)`);
}

main().catch((e) => {
  console.error('ERROR:', e);
  process.exit(1);
});
