-- Set the allowed admin email in the function below before running this script.
create table if not exists public.site_media (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('photo', 'youtube')),
  target text not null,
  title text not null default '',
  url text not null,
  storage_path text,
  created_at timestamptz not null default now(),
  unique (kind, target)
);

alter table public.site_media enable row level security;

create or replace function public.is_site_admin()
returns boolean
language sql
stable
as $$
  select lower(coalesce(auth.jwt() ->> 'email', '')) = lower('YOUR_ADMIN_EMAIL')
$$;
revoke all on function public.is_site_admin() from public;
grant execute on function public.is_site_admin() to authenticated;

drop policy if exists "Anyone can view site media" on public.site_media;
create policy "Anyone can view site media"
  on public.site_media for select
  using (true);

drop policy if exists "Site admin can manage media" on public.site_media;
create policy "Site admin can manage media"
  on public.site_media for all
  to authenticated
  using (public.is_site_admin())
  with check (public.is_site_admin());

grant select on public.site_media to anon;
grant select, insert, update, delete on public.site_media to authenticated;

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

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('site-photos', 'site-photos', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Anyone can view site photos" on storage.objects;
create policy "Anyone can view site photos"
  on storage.objects for select
  using (bucket_id = 'site-photos');

drop policy if exists "Site admin can upload photos" on storage.objects;
create policy "Site admin can upload photos"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'site-photos'
    and public.is_site_admin()
  );

drop policy if exists "Site admin can update photos" on storage.objects;
create policy "Site admin can update photos"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'site-photos'
    and public.is_site_admin()
  )
  with check (
    bucket_id = 'site-photos'
    and public.is_site_admin()
  );

drop policy if exists "Site admin can delete photos" on storage.objects;
create policy "Site admin can delete photos"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'site-photos'
    and public.is_site_admin()
  );
