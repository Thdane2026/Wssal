# WASSAL | وصّال — Development Roadmap

## Current status
The repository contains a bilingual responsive web prototype, a web-app manifest, and a basic service worker. It does **not** yet provide real user accounts, server-backed messages, media storage, push notifications, or calls.

## Delivery phases
### Phase 1 — Product foundation (current)
- [x] Arabic-first responsive landing and chat preview
- [x] Arabic / English language toggle
- [x] Installable web-app metadata
- [x] Basic app-shell offline cache
- [ ] Accessibility and browser smoke tests

### Phase 2 — Secure account foundation
- [ ] Choose and document the backend provider and data region
- [ ] Define user, device, conversation, membership, and message data models
- [ ] Email or phone verification and account recovery
- [ ] Server-side authorization for every conversation operation
- [ ] Session expiry, logout, rate limits, and abuse reporting
- [ ] Privacy policy, terms, retention, and account deletion process

### Phase 3 — Real-time messaging
- [ ] One-to-one text messages
- [ ] Delivery and read states
- [ ] Conversation history and pagination
- [ ] Block and report controls
- [ ] Automated authorization and security tests

### Phase 4 — Groups and media
- [ ] Group creation, roles, and membership controls
- [ ] Secure image and file upload with size/type limits
- [ ] Malware scanning strategy and retention controls

### Phase 5 — Written and voice translation
- [ ] Written message translation with original text preserved
- [ ] Arabic, English, and French as the first supported languages
- [ ] Manual translation first; optional per-chat automatic translation
- [ ] Voice translation pipeline: speech-to-text, translation, and optional text-to-speech playback
- [ ] Show source and target languages and let users correct language selection
- [ ] Obtain clear consent before sending message or audio content to any external translation provider
- [ ] Document provider data handling, retention, regional availability, costs, and limitations
- [ ] Add rate limits, error handling, and tests for mixed-language conversations

### Phase 6 — Mobile and calls
- [ ] Android packaging and device testing
- [ ] Push notifications
- [ ] Voice notes
- [ ] Voice/video calls using a dedicated real-time media service

### Future phase — Regulated financial services
- [ ] Evaluate licensed payment providers by country and currency
- [ ] Legal, KYC/AML, fraud, dispute, consumer-protection, and fee review
- [ ] Do not hold customer funds or enable transfers until a compliant licensed-provider design is approved and tested

## Release gates
A feature is not complete merely because its button or screen exists. It must work end-to-end, enforce authorization on the server, handle errors, and pass tests on supported devices.

## Cost principle
Prefer free development tooling and a free-tier backend for the prototype. Before public launch, review provider limits, data location, backups, security, and likely operating costs. Never promise that a free tier will remain free at scale.