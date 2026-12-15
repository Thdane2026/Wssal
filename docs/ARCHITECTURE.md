# WASSAL — Initial Technical Architecture

## Product boundary
WASSAL is an independent messaging product. The current repository is a static front-end prototype, not a messaging server.

## Recommended incremental architecture
1. **Client:** responsive web application, Arabic (RTL) and English (LTR).
2. **Identity:** managed authentication provider with verified account recovery and secure sessions.
3. **Database:** relational records for profiles, devices, conversations, memberships, and messages.
4. **Authorization:** deny-by-default server-side policies. A user may read or send only within conversations where they are an active member.
5. **Realtime:** subscribe only to conversations the authenticated user is authorized to access.
6. **Media:** private object storage, short-lived authorized download links, upload size/type limits.
7. **Calls:** integrate a dedicated WebRTC/SFU provider only after text messaging is reliable.

## Security requirements
- Never place service-role secrets, database passwords, signing keys, or private API credentials in browser code or this public repository.
- Enforce authorization in the backend/database, not only by hiding interface controls.
- Validate and limit all user input and uploads on the server.
- Apply rate limits to sign-in, message sending, invitations, and uploads.
- Protect account recovery and device/session management.
- Use TLS in transit and encrypted storage at rest through the chosen provider.
- Do not describe the product as end-to-end encrypted until a reviewed end-to-end encryption protocol is implemented and independently assessed.
- Provide block/report flows and a process for responding to abuse.
- Minimize personal data collection and document retention and deletion behavior.

## Provider decision still required
Before provisioning a backend, compare current free-tier limits, supported regions/data residency, authentication methods, realtime limits, storage, backup/export options, and upgrade costs. No provider has been connected or configured yet.

## Initial core data model
- profiles: public display name, avatar reference, locale, created timestamp.
- devices: user ownership, device label, push token metadata, last seen; never store raw authentication secrets.
- conversations: type (direct/group), creator, timestamps.
- conversation_members: conversation, user, role, joined/left timestamps.
- messages: conversation, sender, content type, body or private media reference, timestamps, delivery metadata.

All tables containing user data require explicit row-level authorization policies and tests. The schema above is a planning model, not a deployed database.