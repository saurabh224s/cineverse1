# CineVerse 2.0

A cinematic movie and series discovery application with TMDB metadata, secure account sessions, PostgreSQL-backed watchlists and comments, and an optional catalogue of licensed live streams.

## Rebuild highlights

- Removed browser-exposed TMDB credentials; all catalogue requests use a server-side proxy.
- Replaced demo sign-in with bcrypt password hashing and signed HTTP-only session cookies.
- Added PostgreSQL persistence for accounts, watchlists and comments.
- Added request validation, rate limits, security headers and safe text rendering.
- Removed fake download behavior and scraped third-party streaming embeds. Trailers use YouTube's privacy-enhanced embed. Full-length playback requires streams you own or are licensed to distribute.
- Added health checks, smoke tests and Vercel serverless configuration.

## Local setup

Requirements: Node.js 20+, PostgreSQL and a TMDB API key.

1. Install packages with npm install.
2. Copy .env.example to .env.
3. Set TMDB_API_KEY, a long random JWT_SECRET and DATABASE_URL.
4. Create tables with: psql "$DATABASE_URL" -f db/schema.sql
5. Start with npm run dev.
6. Open http://localhost:3000. Run npm test for smoke tests.

## Environment

- TMDB_API_KEY: server-only TMDB credential.
- JWT_SECRET: secret used to sign session tokens.
- DATABASE_URL: PostgreSQL connection string.
- DATABASE_SSL: defaults to TLS; set false only for trusted local PostgreSQL.
- LIVE_CHANNELS_JSON: optional JSON array of HTTPS streams you are authorized to distribute.
- NODE_ENV: set to production when deployed.

Example live channel configuration in LIVE_CHANNELS_JSON:
[{"id":"channel-1","name":"Channel One","description":"News","streamUrl":"https://your-domain.example/live.m3u8"}]

## Deploy to Vercel

1. Import the repository into Vercel and use the repository root.
2. Add TMDB_API_KEY, JWT_SECRET and DATABASE_URL as project environment variables.
3. Set DATABASE_SSL=true for hosted PostgreSQL when required.
4. Run db/schema.sql once against the hosted database.
5. Deploy.

Use managed PostgreSQL. Serverless filesystem storage is not persistent.

## Credential incident

The previous repository version contained a tracked .env file and a TMDB key in frontend JavaScript. This rebuild removes both from the latest branch tree, but does not erase prior Git history. Revoke/rotate the old TMDB key in TMDB settings immediately and replace it only in server-side environment variables. Rotate any other credentials that were present in the old .env. Rewrite Git history if you need to purge historical secret copies.

## Known scope

CineVerse is a discovery/watchlist product, not a content host. TMDB supplies metadata and artwork, not streaming rights. Full-length video and live TV require operator-configured licensed streams. OAuth/social sign-in, password reset, email verification, and moderation are not included in this foundation release.
