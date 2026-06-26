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

function buildBlock(r) {
  const email = String(r.email).trim().toLowerCase();
  const name = (r.name || email.split('@')[0]).trim();
  const pwd = normalizeBcrypt(r.password);
  const isActive = r.active === true || r.active === 1;
  const uid = randomUUID();
  const meta = JSON.stringify({ name, role: 'user' });
  const appMeta = `{"provider":"email","providers":["email"]}`;
  let block = `WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous, confirmation_token, recovery_token, email_change_token_current, email_change_token_new, email_change, phone_change, phone_change_token, reauthentication_token)
  SELECT '00000000-0000-0000-0000-000000000000','${uid}','authenticated','authenticated',${escSql(email)},${escSql(pwd)},now(),${escSql(appMeta)}::jsonb,${escSql(meta)}::jsonb,now(),now(),FALSE,FALSE,'','','','','','','',''
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email=${escSql(email)} AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;`;
  if (!isActive) {
    block += `\nUPDATE public.profiles SET is_active=FALSE WHERE id='${uid}';`;
  }
  return block;
}

async function main() {
  const pool = await sql.connect(config);
  const result = await pool.request().query(
    `SELECT id, name, email, password, active FROM [users] ORDER BY id`,
  );
  await pool.close();

  const rows = result.recordset.filter((r) => r.email && r.password);
  console.log(`Total usuarios válidos: ${rows.length}`);

  const chunkSize = 40;
  const outDir = path.resolve('scripts', 'chunks');
  await fs.rm(outDir, { recursive: true, force: true });
  await fs.mkdir(outDir, { recursive: true });

  let chunkIndex = 0;
  for (let i = 0; i < rows.length; i += chunkSize) {
    chunkIndex++;
    const slice = rows.slice(i, i + chunkSize);
    const sqlText = slice.map(buildBlock).join('\n\n');
    const file = path.join(outDir, `chunk_${String(chunkIndex).padStart(2, '0')}.sql`);
    await fs.writeFile(file, sqlText, 'utf8');
    console.log(`Chunk ${chunkIndex}: ${slice.length} usuarios → ${file}`);
  }
  console.log(`Total chunks: ${chunkIndex}`);
}

main().catch((e) => {
  console.error('ERROR:', e);
  process.exit(1);
});
