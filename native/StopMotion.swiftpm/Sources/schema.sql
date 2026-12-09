CREATE TABLE IF NOT EXISTS project (
    id TEXT PRIMARY KEY NOT NULL,
    name TEXT NOT NULL CHECK(length(trim(name)) > 0),
    format TEXT NOT NULL CHECK(format IN ('portrait', 'landscape', 'square'))
);
