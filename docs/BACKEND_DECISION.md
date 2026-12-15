# Backend decision: Supabase (proposed)

Status: proposed for the first working backend; no external project has been created or connected.

## Why Supabase
- PostgreSQL fits the relational model for users, conversations, memberships, and messages.
- Supabase Auth, Realtime, and private Storage cover useful first milestones without assembling multiple vendors.
- The Free plan is suitable for development and a small pilot, not a production availability promise.

## Initial cost and limits
The official pricing page currently lists Free at $0/month, with 500 MB database size, 1 GB file storage, 5 GB egress, and 50,000 monthly active users. Free projects pause after one week of inactivity. Pro currently starts at $25/month and includes daily backups; no paid plan is authorized by this decision. Recheck pricing before launch because quotas can change.

## Region
For an EU-first deployment, choose the specific AWS Paris region (`eu-west-3`) or Frankfurt (`eu-central-1`) when creating the project. Region selection is effectively permanent: moving later requires a new project and migration. Supabase states that the primary database, Auth service, and Storage origin are hosted in the selected region. This is a data-location control, not a guarantee of GDPR compliance; the application still needs lawful processing, privacy notices, retention/deletion workflows, and appropriate access controls.

## Security guardrails
- Never commit service-role keys, database passwords, OAuth secrets, or other credentials.
- Enable Row Level Security on every user-facing table.
- Keep private media in non-public buckets and issue short-lived signed URLs only after authorization.
- Do not claim end-to-end encryption until a real protocol is implemented and independently reviewed.
- Do not store phone numbers or contact discovery data until the product's consent and abuse-prevention design is ready.
- Add rate limits, account recovery, reporting/blocking, backups, monitoring, and security tests before public launch.

## Next steps
1. Create a Supabase account/project only with the owner's explicit action.
2. Select an exact EU region before provisioning; do not create a project until the region and account ownership are confirmed.
3. Apply and test the SQL migration in a disposable development project.
4. Implement and test Auth, membership authorization, messaging, private media, and abuse controls.
5. Keep the product marked as a prototype until end-to-end tests pass.

Sources:
- https://supabase.com/pricing
- https://supabase.com/docs/guides/platform/regions
- https://supabase.com/docs/guides/security/gdpr-compliance
