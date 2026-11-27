# WorkConnect — runnable marketplace starter

A mobile-first local skilled-worker marketplace starter with customer and worker portals, profile onboarding, job creation, basic keyword service suggestion, worker matching by profession and availability, job acceptance, job status updates, quotation approval, cash payment records, review and worker earnings. It is a **development starter, not a production-ready commercial service**. Production integrations described in the specification (OTP SMS, AI, translation, maps/geolocation, cloud file storage, push/SMS/WhatsApp notifications, online payments, database persistence and robust admin) require additional setup and implementation.

## Requirements
- Node.js 18 or later
- npm

## Run locally
1. Extract the ZIP.
2. In a terminal, change into the project folder.
3. Install dependencies: `npm install`
4. Start: `npm start`
5. Open `http://localhost:3000`

## Demo OTP
In default development mode, `/api/otp/send` returns the OTP in its API response and UI. The development OTP flow is not real SMS verification. Configure a real OTP provider and security controls before launch. Do not deploy with development OTP mode enabled.

## Demo flow
- Log in as a customer using a mobile number and development OTP; fill in the profile; create a request.
- Log in as a worker using a different number and OTP; complete worker profile and choose profession(s); availability is set to available.
- Worker dashboard shows matching requests and can accept/decline. Customer portal shows assignment status. Worker can update status, submit quotation. Customer can approve quotation, record cash payment and confirm it, then leave review.

## Admin stats endpoint
Set `ADMIN_KEY` in environment and call `GET /api/admin/stats` with header `x-admin-key`. This is a minimal demonstration endpoint only; a proper admin login, RBAC, audit logging and admin UI must be implemented before deployment.

## Data storage
Demo data is written to `store.json`. This is not suitable for multi-instance production deployment or sensitive data. Use PostgreSQL (e.g. Supabase), migrations, transactions, backups and access control in production.

## Production integration checklist
- Real SMS OTP provider; OTP expiry, abuse limits, secure verification and session/token hardening.
- PostgreSQL schema and migrations; replace JSON file storage.
- AI work classification and translation API with provider configuration, consent, safety and fallback handling.
- Maps/geocoding, privacy controls and distance-based matching.
- Push/in-app notification service and realtime delivery.
- Secure object storage for profile/job images and verification documents.
- Razorpay or other gateway with server-side signature verification and webhook reconciliation; never trust client payment claims.
- Admin portal, verification, complaint/dispute workflows, moderation and reports.
- Rate limiting, CSRF/security headers, validation, logging, monitoring, backup, retention, privacy policy, terms, account deletion, HTTPS.
- Add tests, accessibility checks, language translations, UI states, production deployment configuration.

## Files
- `server.js`: API and development persistence
- `public/index.html`: responsive UI and client
- `schema.sql`: suggested PostgreSQL schema (not connected in this starter)
- `.env.example`: environment variables template
