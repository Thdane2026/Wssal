# WASSAL | وصّال

**تواصل بثقة، وكن على يقين.**  
**An independent, multilingual communication platform in development.**

WASSAL aims to make communication across languages and borders simpler, while treating honesty, privacy, safety, and accessibility as product foundations.

## Product vision

Build an independent communication service with Arabic and English interfaces first, and a planned written and voice translator supporting Arabic, English, and French.

## Planned capabilities

- One-to-one messaging and group conversations.
- Image and file sharing, plus voice messages.
- Voice and video calls.
- Optional written and voice translation, preserving the original message.
- Strong privacy controls, account safety, and abuse reporting.
- Possible future person-to-person payments only through appropriately licensed providers and after legal and security review.

These are product goals, not claims that the features are already available.

## Current verified status

- A static bilingual web interface prototype is present in the repository.
- A PWA manifest and basic service-worker shell are included.
- Initial Supabase database migrations and a security test plan are drafted on the `feature/supabase-foundation` branch.
- No live Supabase project is connected; migrations have not been applied to a database.
- Real authentication, live messaging, uploads, translation, calls, wallet, and money transfers are not currently operational.
- No production security or end-to-end acceptance tests have been completed.

## Project documents

- [Product requirements and roadmap](docs/PRODUCT_REQUIREMENTS.md)
- [Honesty and integrity charter](docs/BRAND_AND_TRUST_CHARTER.md)
- [Security policy](SECURITY.md)

Backend foundation documents are currently on the development branch:
- `docs/BACKEND_DECISION.md`
- `docs/SECURITY_TEST_PLAN.md`
- `supabase/migrations/`

## Development principles

1. Never label a planned or visual feature as working.
2. Do not claim end-to-end encryption or other security guarantees without implementation, review, and testing.
3. Keep secrets out of source control and enforce server-side authorization.
4. Disclose third-party processing and costs before users opt in.
5. Do not incur paid infrastructure costs without explicit project-owner approval.
6. Treat security and two-user acceptance tests as release blockers.

## Technology direction

The current prototype uses HTML, CSS, and JavaScript. Supabase is the proposed first backend, subject to security review, owner-controlled project setup, and testing in a disposable development environment.

---

**WASSAL | وصّال — تواصل بثقة، وكن على يقين.**
