-- WASSAL backend hardening: membership checks and atomic conversation creation.
-- Draft migration only. Review and test in a disposable Supabase project before deployment.

-- SECURITY DEFINER avoids recursive RLS evaluation when policies need to ask
-- whether the current user belongs to a conversation. The function owner must
-- be a trusted role that bypasses RLS (normally the migration owner).
create or replace function public.is_conversation_member(p_conversation_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.conversation_members cm
    where cm.conversation_id = p_conversation_id
      and cm.user_id = (select auth.uid())
  );
$$;

revoke all on function public.is_conversation_member(uuid) from public;
grant execute on function public.is_conversation_member(uuid) to authenticated;

-- Remove policies that query conversation_members from within policies on
-- conversations/members, which can cause recursive RLS evaluation.
drop policy if exists "conversations_select_members" on public.conversations;
drop policy if exists "members_select_fellow_members" on public.conversation_members;
drop policy if exists "messages_select_members" on public.messages;
drop policy if exists "messages_insert_as_self_member" on public.messages;

create policy "conversations_select_members"
  on public.conversations for select to authenticated
  using (public.is_conversation_member(id));

create policy "members_select_fellow_members"
  on public.conversation_members for select to authenticated
  using (public.is_conversation_member(conversation_id));

create policy "messages_select_members"
  on public.messages for select to authenticated
  using (public.is_conversation_member(conversation_id));

create policy "messages_insert_as_self_member"
  on public.messages for insert to authenticated
  with check (
    sender_id = (select auth.uid())
    and public.is_conversation_member(conversation_id)
  );

-- Conversation creation and creator membership are performed atomically.
create or replace function public.create_conversation(
  p_kind text default 'direct',
  p_title text default null
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user_id uuid := auth.uid();
  v_conversation_id uuid;
begin
  if v_user_id is null then
    raise exception 'Authentication required' using errcode = '28000';
  end if;

  if p_kind not in ('direct', 'group') then
    raise exception 'Unsupported conversation kind' using errcode = '22023';
  end if;

  if p_title is not null and char_length(p_title) > 120 then
    raise exception 'Conversation title is too long' using errcode = '22023';
  end if;

  insert into public.conversations (kind, title, created_by)
  values (p_kind, p_title, v_user_id)
  returning id into v_conversation_id;

  insert into public.conversation_members (conversation_id, user_id, member_role)
  values (v_conversation_id, v_user_id, 'owner');

  return v_conversation_id;
end;
$$;

revoke all on function public.create_conversation(text, text) from public;
revoke all on function public.create_conversation(text, text) from anon;
grant execute on function public.create_conversation(text, text) to authenticated;

-- Prevent clients from bypassing the atomic RPC with the old two-step inserts.
drop policy if exists "conversations_insert_creator" on public.conversations;
drop policy if exists "members_insert_self_for_new_conversation" on public.conversation_members;

-- Direct INSERT is now intentionally unavailable to authenticated clients.
-- Trusted invitation/admin flows must be added as separately audited RPCs.
