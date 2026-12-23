CREATE TABLE IF NOT EXISTS active_sessions (
  id TEXT PRIMARY KEY,
  account_id TEXT NOT NULL,
  expires_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS active_sessions_owner_expiry ON active_sessions(account_id, expires_at);
