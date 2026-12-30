# Real Estate Website

A private real-estate showcase with a public catalog and a password-protected owner dashboard.

## Architecture
- Cloudflare Worker + Static Assets
- D1 database for property data
- R2 bucket for property photos
- Admin password and session secret configured as Worker secrets

## Setup
1. Create a D1 database and an R2 bucket in Cloudflare.
2. Update `database_id` and the bucket name in `wrangler.jsonc`.
3. Run `npx wrangler d1 execute real-estate-db --remote --file=./schema.sql`.
4. Set secrets: `npx wrangler secret put ADMIN_PASSWORD` and `npx wrangler secret put SESSION_SECRET`.
5. Deploy: `npx wrangler deploy`.

The app intentionally contains no default admin password. Configure secrets before enabling public access.
