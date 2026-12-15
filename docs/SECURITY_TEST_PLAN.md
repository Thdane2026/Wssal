# WASSAL backend security test plan

Status: planned tests; no Supabase project is connected and no migration has been run.

## Before testing
1. Create a disposable Supabase development project only after the owner approves the region and account setup.
2. Apply migrations in numeric order.
3. Create two test users, User A and User B. Do not use real personal accounts or real messages.
4. Run the checks below through authenticated sessions, not the SQL editor's privileged role.

## Required checks

- Unauthenticated caller cannot execute `create_conversation`.
- User A can call `create_conversation('direct', null)` and receives a conversation ID.
- The new conversation has exactly one initial member: User A with role `owner`.
- User B cannot select that conversation or its messages before being added through a future trusted invitation flow.
- User B cannot insert a message into User A's conversation.
- User A can insert a message with their own sender ID into their conversation.
- User A cannot insert a message while claiming User B as sender.
- User A cannot create a conversation with an unsupported kind or a title longer than 120 characters.
- Membership and conversation visibility queries complete without RLS recursion errors.
- Deleting a conversation removes its messages and memberships through the declared foreign keys.

## Release blockers

- The invitation and group-member management flow does not exist yet.
- Profile creation and profile privacy rules need a separate review.
- Message editing, deletion semantics, read receipts, blocking, abuse reporting, rate limits, and media storage policies are not implemented.
- Review function ownership and privileges in the actual Supabase project; SECURITY DEFINER functions must remain owned by a trusted database role.
- Run automated tests with at least two users and inspect Supabase logs before considering any public beta.

Passing this checklist is not implied by adding the migration. It must be executed against a real test project first.


## Additional checks for migration 0002

- Authenticated clients cannot directly INSERT into `conversations`; they must use the `create_conversation` RPC.
- Authenticated clients cannot directly INSERT into `conversation_members`; invitations remain unavailable until a trusted flow is implemented.
- `is_conversation_member` is executable by authenticated users only and returns membership status without triggering recursive RLS.
- Verify both helper functions have a trusted owner that bypasses RLS, and that their fixed empty search path prevents object-shadowing.
- Verify a failed membership insert rolls back the conversation insert, leaving no orphan conversation.
- Verify invalid kinds, overlong titles, and unauthenticated calls fail without creating rows.
