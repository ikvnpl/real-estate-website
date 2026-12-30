# Real Estate Website

Arabic real-estate catalog with a public website and a protected owner dashboard.

## Included
- Public property catalog with search and filters.
- Property detail cards, price, location, size, bedrooms and status.
- Inquiry form stored in D1.
- Protected admin login, property create/edit/delete, publish/unpublish.
- Multiple property photo uploads to R2.
- Responsive Arabic RTL layout.

## Cloudflare deployment
1. In Cloudflare, create a **D1** database named `real-estate-db`.
2. Create an **R2** bucket named `real-estate-photos`.
3. Copy the D1 database ID into `wrangler.jsonc`, replacing `REPLACE_WITH_CLOUDFLARE_D1_DATABASE_ID`.
4. Install Wrangler locally: `npm install -D wrangler` (or use `npx wrangler`).
5. Apply the schema: `npx wrangler d1 execute real-estate-db --remote --file=./schema.sql`.
6. Set secrets (do not put passwords in source code):
   - `npx wrangler secret put ADMIN_PASSWORD`
   - `npx wrangler secret put SESSION_SECRET` (use a long random secret)
7. Deploy: `npx wrangler deploy`.

## Links after deployment
- Public site: your deployed domain
- Admin: `https://YOUR-DOMAIN/admin.html`

## Important
The repository is source code, not a live deployment. The dashboard must not be exposed publicly until both Worker secrets are configured and the D1/R2 bindings are valid. The inquiry form stores leads in the protected dashboard; direct WhatsApp delivery needs the owner's WhatsApp number or WhatsApp Business API configuration.
