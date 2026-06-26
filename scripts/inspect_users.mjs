import 'dotenv/config';
import sql from 'mssql';

const config = {
  server: process.env.SQLSERVER_HOST_CENTRAL,
  database: process.env.SQLSERVER_DATABASE_CENTRAL,
  user: process.env.SQLSERVER_USER_CENTRAL,
  password: process.env.SQLSERVER_PASSWORD_CENTRAL,
  options: {
    encrypt: false,
    trustServerCertificate: true,
    enableArithAbort: true,
  },
  connectionTimeout: (Number(process.env.SQLSERVER_TIMEOUT_CENTRAL) || 5) * 1000,
  requestTimeout: 15000,
};

async function main() {
  const pool = await sql.connect(config);
  console.log('=== Conectado a', config.server, '/', config.database, '===');

  const tables = await pool.request().query(`
    SELECT TABLE_SCHEMA, TABLE_NAME
    FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_TYPE = 'BASE TABLE'
      AND TABLE_NAME LIKE 'user%'
    ORDER BY TABLE_SCHEMA, TABLE_NAME
  `);
  console.log('\n--- Tablas que empiezan con user ---');
  console.table(tables.recordset);

  const cols = await pool.request().query(`
    SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, IS_NULLABLE
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'users'
    ORDER BY ORDINAL_POSITION
  `);
  console.log('\n--- Columnas de la tabla users ---');
  console.table(cols.recordset);

  const count = await pool.request().query(`SELECT COUNT(*) AS total FROM [users]`);
  console.log('\n--- Total filas en users ---');
  console.log(count.recordset[0]);

  const sample = await pool.request().query(`SELECT TOP 5 * FROM [users]`);
  console.log('\n--- Muestra (5 filas) ---');
  console.log(JSON.stringify(sample.recordset, null, 2));

  await pool.close();
}

main().catch((err) => {
  console.error('ERROR:', err);
  process.exit(1);
});
