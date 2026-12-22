-- Run this once in Supabase SQL Editor to enable admin editing of trial results.
-- Uses the existing public.is_site_admin() function and its configured admin email.
create table if not exists public.site_feedback (
  slot smallint primary key check (slot between 1 and 2),
  reviewer text not null default '',
  feedback text not null default '',
  changes text not null default '',
  updated_at timestamptz not null default now()
);

alter table public.site_feedback enable row level security;

drop policy if exists "Anyone can view trial feedback" on public.site_feedback;
create policy "Anyone can view trial feedback"
  on public.site_feedback for select
  using (true);

drop policy if exists "Site admin can manage trial feedback" on public.site_feedback;
create policy "Site admin can manage trial feedback"
  on public.site_feedback for all
  to authenticated
  using (public.is_site_admin())
  with check (public.is_site_admin());

grant select on public.site_feedback to anon;
grant select, insert, update, delete on public.site_feedback to authenticated;
