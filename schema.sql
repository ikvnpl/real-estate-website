PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS properties (
 id TEXT PRIMARY KEY,
 title TEXT NOT NULL,
 description TEXT NOT NULL DEFAULT '',
 price REAL,
 currency TEXT NOT NULL DEFAULT 'USD',
 purpose TEXT NOT NULL DEFAULT 'sale',
 property_type TEXT NOT NULL DEFAULT 'apartment',
 city TEXT NOT NULL DEFAULT '',
 area TEXT NOT NULL DEFAULT '',
 address TEXT NOT NULL DEFAULT '',
 size REAL,
 bedrooms INTEGER,
 bathrooms INTEGER,
 status TEXT NOT NULL DEFAULT 'available',
 featured INTEGER NOT NULL DEFAULT 0,
 published INTEGER NOT NULL DEFAULT 1,
 cover_key TEXT,
 photos TEXT NOT NULL DEFAULT '[]',
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_properties_public ON properties(published,status,created_at);
CREATE TABLE IF NOT EXISTS inquiries (
 id TEXT PRIMARY KEY,
 property_id TEXT,
 name TEXT NOT NULL,
 phone TEXT NOT NULL,
 message TEXT NOT NULL DEFAULT '',
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY(property_id) REFERENCES properties(id) ON DELETE SET NULL
);
