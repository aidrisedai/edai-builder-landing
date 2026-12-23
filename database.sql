-- EdAI waitlist. Paste all of this into Supabase > SQL Editor and press Run.
-- Safe in a project that another app uses: it only adds one table and one function,
-- both with "edai" in the name, and touches nothing else.
-- Safe to run more than once: it never deletes signups.
begin;

create table if not exists public.edai_waitlist (
  id         uuid primary key default gen_random_uuid(),
  email      text not null check (length(email) <= 254 and email ~* '^[a-z0-9_][a-z0-9._%+''-]*@[a-z0-9-]+(\.[a-z0-9-]+)+$'),
  role       text not null check (role in ('Parent', 'Student', 'Mentor')),
  created_at timestamptz not null default now()
);
-- One row per person, however they capitalise their address.
create unique index if not exists edai_waitlist_email_key on public.edai_waitlist (lower(email));

-- Website visitors, and users of any other app in this project, cannot read,
-- change or delete signups. You can, in the Supabase dashboard.
alter table public.edai_waitlist enable row level security;
revoke all on public.edai_waitlist from public, anon, authenticated;

-- The one thing visitors can do is call this. Signing up twice changes nothing,
-- and the answer is the same, so nobody can use it to check who is on the list.
create or replace function public.join_edai_waitlist(email text, role text)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.edai_waitlist (email, role)
  values (trim(join_edai_waitlist.email), join_edai_waitlist.role)
  on conflict do nothing;
$$;
revoke all on function public.join_edai_waitlist(text, text) from public, authenticated;
grant execute on function public.join_edai_waitlist(text, text) to anon;

commit;
notify pgrst, 'reload schema';
