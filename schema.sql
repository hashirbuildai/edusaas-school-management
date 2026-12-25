-- EduSaaS Cloudflare D1 schema (also auto-created by GET /api/setup)
CREATE TABLE IF NOT EXISTS plans(id TEXT PRIMARY KEY,name TEXT,price INTEGER,features TEXT,limits TEXT,popular INTEGER,active INTEGER);
CREATE TABLE IF NOT EXISTS schools(id TEXT PRIMARY KEY,name TEXT,slug TEXT UNIQUE,city TEXT,plan TEXT,status TEXT,website_enabled INTEGER DEFAULT 0,api_key_hash TEXT,allowed_origins TEXT,created_at TEXT);
CREATE TABLE IF NOT EXISTS users(id TEXT PRIMARY KEY,school_id TEXT,name TEXT,email TEXT UNIQUE,pass_hash TEXT,role TEXT,must_change INTEGER DEFAULT 0);
CREATE TABLE IF NOT EXISTS orders(id TEXT PRIMARY KEY,school_name TEXT,city TEXT,contact_name TEXT,email TEXT,phone TEXT,plan TEXT,amount INTEGER,method TEXT,status TEXT,screenshot_name TEXT,school_id TEXT,created_at TEXT);
CREATE TABLE IF NOT EXISTS records(id TEXT PRIMARY KEY,school_id TEXT,type TEXT,data TEXT,created_at TEXT);
CREATE INDEX IF NOT EXISTS idx_records ON records(school_id,type);
-- records.type: students|teachers|classes|attendance|fees|exams|results|timetable|notices|parents|inquiries
-- KV: SESSIONS (sessions), FILES_KV (payment screenshots)
