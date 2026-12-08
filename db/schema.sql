CREATE TABLE IF NOT EXISTS users (
 id BIGSERIAL PRIMARY KEY,
 name VARCHAR(80) NOT NULL,
 email VARCHAR(254) NOT NULL UNIQUE,
 password_hash TEXT NOT NULL,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS watchlist (
 id BIGSERIAL PRIMARY KEY,
 user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 tmdb_id BIGINT NOT NULL,
 media_type VARCHAR(8) NOT NULL CHECK(media_type IN ('movie','tv')),
 title VARCHAR(240) NOT NULL,
 poster_path TEXT,
 release_date VARCHAR(20),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
 UNIQUE(user_id,tmdb_id,media_type)
);
CREATE INDEX IF NOT EXISTS watchlist_user_created_idx ON watchlist(user_id,created_at DESC);
CREATE TABLE IF NOT EXISTS comments (
 id BIGSERIAL PRIMARY KEY,
 user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 media_type VARCHAR(8) NOT NULL CHECK(media_type IN ('movie','tv')),
 tmdb_id BIGINT NOT NULL,
 body VARCHAR(1000) NOT NULL,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS comments_title_created_idx ON comments(media_type,tmdb_id,created_at DESC);