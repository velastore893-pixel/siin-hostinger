import mysql from "mysql2/promise";
import { drizzle } from "drizzle-orm/mysql2";

const required = ["DB_HOST", "DB_USER", "DB_PASSWORD", "DB_NAME"] as const;
for (const key of required) {
  if (!process.env[key]) throw new Error(`${key} is required`);
}

const globalForDb = globalThis as typeof globalThis & { __cuireliteMysqlPool?: mysql.Pool };
export const pool = globalForDb.__cuireliteMysqlPool ?? mysql.createPool({
  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: Number(process.env.DB_CONNECTION_LIMIT || 5),
  queueLimit: 0,
  charset: "utf8mb4",
});
globalForDb.__cuireliteMysqlPool = pool;
export const db = drizzle(pool);
