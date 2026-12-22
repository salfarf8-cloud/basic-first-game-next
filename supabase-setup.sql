-- Replace YOUR_ADMIN_EMAIL before running this script in Supabase SQL Editor.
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

drop policy if exists "Anyone can view site media" on public.site_media;
create policy "Anyone can view site media"
  on public.site_media for select
  using (true);

drop policy if exists "Site admin can manage media" on public.site_media;
create policy "Site admin can manage media"
  on public.site_media for all
  to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL'))
  with check (lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL'));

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
    and lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL')
  );

drop policy if exists "Site admin can update photos" on storage.objects;
create policy "Site admin can update photos"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'site-photos'
    and lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL')
  )
  with check (
    bucket_id = 'site-photos'
    and lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL')
  );

drop policy if exists "Site admin can delete photos" on storage.objects;
create policy "Site admin can delete photos"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'site-photos'
    and lower(auth.jwt() ->> 'email') = lower('YOUR_ADMIN_EMAIL')
  );
