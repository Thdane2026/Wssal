-- WASSAL initial relational schema (draft; not yet deployed).
-- Apply only to a disposable development project after reviewing this migration.
-- Supabase Auth owns identities; public.profiles stores minimal public profile data.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 1 and 80),
  avatar_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.conversations (
  id uuid primary key default gen_random_uuid(),
  kind text not null default 'direct' check (kind in ('direct', 'group')),
  title text check (title is null or char_length(title) <= 120),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.conversation_members (
  conversation_id uuid not null references public.conversations(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  member_role text not null default 'member' check (member_role in ('owner', 'admin', 'member')),
  joined_at timestamptz not null default now(),
  primary key (conversation_id, user_id)
);

create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.conversations(id) on delete cascade,
  sender_id uuid not null references auth.users(id) on delete restrict,
  body text not null check (char_length(body) between 1 and 10000),
  created_at timestamptz not null default now(),
  edited_at timestamptz,
  deleted_at timestamptz
);

create index if not exists conversation_members_user_idx
  on public.conversation_members(user_id, conversation_id);
create index if not exists messages_conversation_created_idx
  on public.messages(conversation_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.conversations enable row level security;
alter table public.conversation_members enable row level security;
alter table public.messages enable row level security;

-- Profiles: authenticated users can read profiles; each user controls their own row.
create policy "profiles_select_authenticated"
  on public.profiles for select to authenticated using (true);
create policy "profiles_insert_self"
  on public.profiles for insert to authenticated with check (id = (select auth.uid()));
create policy "profiles_update_self"
  on public.profiles for update to authenticated
  using (id = (select auth.uid())) with check (id = (select auth.uid()));

-- Conversation visibility is membership-based.
create policy "conversations_select_members"
  on public.conversations for select to authenticated
  using (exists (
    select 1 from public.conversation_members cm
    where cm.conversation_id = id and cm.user_id = (select auth.uid())
  ));

-- A user may create a conversation only as its creator.
create policy "conversations_insert_creator"
  on public.conversations for insert to authenticated
  with check (created_by = (select auth.uid()));

create policy "members_select_fellow_members"
  on public.conversation_members for select to authenticated
  using (exists (
    select 1 from public.conversation_members mine
    where mine.conversation_id = conversation_id
      and mine.user_id = (select auth.uid())
  ));

-- Bootstrap only the creator's own membership. Invitations/admin changes need
-- a trusted server-side function with explicit authorization in a later migration.
create policy "members_insert_self_for_new_conversation"
  on public.conversation_members for insert to authenticated
  with check (
    user_id = (select auth.uid())
    and exists (
      select 1 from public.conversations c
      where c.id = conversation_id and c.created_by = (select auth.uid())
    )
  );

create policy "messages_select_members"
  on public.messages for select to authenticated
  using (exists (
    select 1 from public.conversation_members cm
    where cm.conversation_id = conversation_id
      and cm.user_id = (select auth.uid())
  ));

create policy "messages_insert_as_self_member"
  on public.messages for insert to authenticated
  with check (
    sender_id = (select auth.uid())
    and exists (
      select 1 from public.conversation_members cm
      where cm.conversation_id = conversation_id
        and cm.user_id = (select auth.uid())
    )
  );

create policy "messages_delete_own"
  on public.messages for delete to authenticated
  using (sender_id = (select auth.uid()));

-- Deliberately no client-side UPDATE policies for messages or memberships yet.
-- Add narrowly scoped server-side flows for editing, moderation, invitations,
-- read receipts, and group administration after threat-model review.
