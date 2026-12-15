# WASSAL | وصّال — Product Requirements & Vision

## Product vision
WASSAL is an independent, multilingual communication platform intended to help people communicate across countries and languages. The product should grow in verified stages, with privacy, safety, reliability, accessibility, and honest feature claims as non-negotiable principles.

This document is the central product-ideas register. New ideas should be added here and to the relevant delivery phase rather than silently replacing earlier ideas.

## Product principles
- Build real, testable functionality; a mock screen is not a completed feature.
- Privacy and security must be designed into the backend, not represented by interface labels alone.
- Preserve user choice: users control translation, notifications, visibility, and account settings.
- Be transparent about limitations, data processing, costs, and availability by country.
- Start with a small reliable core and expand without losing the long-term vision.
- Do not activate paid services or incur costs without explicit project-owner approval.

## Languages and accessibility
- Arabic and English interface support, with correct RTL/LTR layout.
- French is an initial target language for translation.
- Design for adding more interface and translation languages over time.
- Clear, accessible controls and understandable privacy explanations.

## Communication features

### Core messaging
- User registration, verification, sign-in, sign-out, and account recovery.
- One-to-one text conversations.
- Message history, delivery/read states, and sensible pagination.
- Conversation list, profile basics, and device/session management.
- Block, report, and abuse-response controls.

### Groups
- Create and manage group conversations.
- Membership invitations, roles, and permission controls.
- Group administration and member removal with clear audit behavior.

### Media and voice
- Share images and files with private access controls and upload limits.
- Voice messages.
- Optional message reactions and reply/thread capabilities may be evaluated later; they are not launch commitments.

### Voice and video calls
- Real-time voice calls and video calls.
- Call permissions, connection states, failure handling, and privacy controls.
- Calls require a dedicated real-time media architecture and must be tested on real devices and networks.

## Built-in written and voice translator

### Written translation
- Translate message text between supported languages.
- Preserve the original message and make the translation clearly distinguishable.
- Allow users to view the original at any time.
- Offer manual translation and an optional per-conversation automatic-translation setting.
- Let users correct source/target language selection.

### Voice translation
- Speech-to-text transcription.
- Translation of the recognized text.
- Optional text-to-speech playback of the translated result.
- Where practical, show the transcript and translated text so users can verify what was heard.
- Handle noisy audio, accents, and dialects gracefully; indicate uncertainty rather than inventing certainty.

### Translation privacy and quality
- Ask for clear consent before audio or message content is sent to an external translation provider.
- Disclose provider, processing purpose, retention, and data-use terms.
- Keep provider credentials on the server; never expose secret keys in the app.
- Keep original content available and warn that machine translation can be inaccurate and is not certified.
- Apply quotas, rate limits, cost controls, and error handling.
- Translation is planned and not yet implemented.

## Future financial services (not part of the initial release)
- Explore person-to-person money transfers and a possible wallet/balance experience.
- Show transaction history, confirmations, fees, currency, and status transparently if a compliant provider supports them.
- Evaluate licensed payment providers separately for each supported country and currency.
- Complete legal and compliance review, including licensing, KYC/AML, fraud prevention, sanctions screening where applicable, disputes, refunds, and consumer protection.
- Do not hold customer funds, represent that transfers are available, or enable real transactions until a licensed compliant design is approved, integrated, and independently tested.
- This is a future concept only; no wallet, payment provider, or transfer function currently exists.

## Privacy, security, and trust
- Server-side authorization for every private resource.
- TLS in transit and provider-backed encryption at rest.
- Secure session handling, recovery, rate limiting, and abuse controls.
- Data minimization, retention rules, export/deletion processes, and clear privacy terms.
- Do not claim end-to-end encryption until an appropriate protocol is implemented, reviewed, and tested.
- Security review and negative authorization tests before public release.

## Delivery strategy
1. Establish and test identity, backend authorization, and basic one-to-one text messaging.
2. Add group conversations and controlled media sharing.
3. Add voice messages and push notifications.
4. Add written and voice translation with privacy disclosures and quality testing.
5. Add voice/video calls after real-time infrastructure and device testing.
6. Evaluate regulated financial services only as a separate future program.

## Current implementation status (honest baseline)
The repository currently contains a static bilingual web prototype and planning documents. Backend migrations are drafts and have not been applied to a live database. Real authentication, live messaging, uploads, translation, calls, wallet, and money transfers are not currently available. Every feature must pass end-to-end tests before being marked complete.


## Honesty and integrity charter
The product and brand are governed by the [WASSAL Honesty & Integrity Charter](BRAND_AND_TRUST_CHARTER.md). Its principles require truthful feature claims, responsible handling of personal data, no hidden fees, privacy and financial safeguards, respect for users, and accountability for mistakes.

The charter is a documented commitment, not evidence that every safeguard is already implemented. Technical controls must be developed, tested, and verified independently.
