CREATE TABLE IF NOT EXISTS users (
    username TEXT PRIMARY KEY,
    password TEXT NOT NULL,
    salt     TEXT NOT NULL
) STRICT;

CREATE TABLE IF NOT EXISTS chats (
    seq   INTEGER PRIMARY KEY AUTOINCREMENT,
    id    TEXT NOT NULL UNIQUE,
    name  TEXT NOT NULL,
    owner TEXT NOT NULL REFERENCES users (username) ON UPDATE CASCADE
) STRICT;

CREATE TABLE IF NOT EXISTS chat_members (
    username TEXT NOT NULL REFERENCES users (username) ON UPDATE CASCADE ON DELETE CASCADE,
    chat_id  TEXT NOT NULL REFERENCES chats (id) ON DELETE CASCADE,
    is_owner INTEGER NOT NULL DEFAULT 0 CHECK (is_owner IN (0, 1)),
    PRIMARY KEY (username, chat_id)
) STRICT;

CREATE TABLE IF NOT EXISTS messages (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    chat_id   TEXT NOT NULL REFERENCES chats (id) ON DELETE CASCADE,
    username  TEXT NOT NULL,
    message   TEXT NOT NULL,
    timestamp INTEGER NOT NULL
) STRICT;

CREATE INDEX IF NOT EXISTS idx_messages_chat_id ON messages (chat_id, id);
CREATE INDEX IF NOT EXISTS idx_chat_members_chat_id ON chat_members (chat_id);
CREATE INDEX IF NOT EXISTS idx_chats_owner ON chats (owner);
