import mysql from 'mysql2/promise';

let pool;

function getPool() {
  if (!process.env.DB_USER || !process.env.DB_PASSWORD || !process.env.DB_NAME) {
    const error = new Error('Veritabanı ayarları eksik.');
    error.code = 'DB_CONFIG_MISSING';
    throw error;
  }

  pool ??= mysql.createPool({
    // Aynı bilgisayardaki MySQL'e Unix socket ile bağlanılabilir.
    // Böylece TCP üzerinde RSA anahtarı indirilmesi gerekmez.
    socketPath: process.env.DB_SOCKET_PATH || undefined,
    host: process.env.DB_HOST || '127.0.0.1',
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    charset: 'utf8mb4',
    connectTimeout: 3000,
    connectionLimit: 5,
    waitForConnections: true,
    queueLimit: 10,
  });

  return pool;
}

export async function queryDatabase(sql, values = []) {
  const [rows] = await getPool().execute(sql, values);
  return rows;
}

export async function closeDatabase() {
  if (pool) await pool.end();
  pool = undefined;
}

export async function transactionDatabase(work) {
  const connection = await getPool().getConnection();
  try {
    await connection.beginTransaction();
    const result = await work(async (sql, values = []) => {
      const [rows] = await connection.execute(sql, values);
      return rows;
    });
    await connection.commit();
    return result;
  } catch (error) {
    await connection.rollback();
    throw error;
  } finally { connection.release(); }
}

export async function checkDatabase() {
  // Bağlantıyı ve seçilen veritabanını gerçek bir sorguyla doğrula.
  const rows = await queryDatabase('SELECT 1 AS connected, DATABASE() AS db');
  if (rows[0]?.connected !== 1 || rows[0]?.db !== process.env.DB_NAME) {
    const error = new Error('Veritabanı kontrolü başarısız.');
    error.code = 'DB_CHECK_FAILED';
    throw error;
  }
}
