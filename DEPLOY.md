# Deployment notes (review before publishing)

1. Push this project to a private/public Git repository as appropriate.
2. Deploy the Node service on Render/Railway or a similar Node host.
3. For production, disable development OTP and wire an SMS provider before enabling authentication.
4. Connect PostgreSQL and migrate away from `store.json` before serving real users.
5. Configure HTTPS, monitoring, backups, API secrets and security policies.
6. Do not treat this package as production-ready; integration and security work listed in README remains.
