-- 0001_init.sql — skema awal HafidzDev Kit (integrasi Supabase + Better Auth).
--
-- Status: KODE INTEGRASI SIAP, BELUM LIVE. Tidak ada project Supabase yang
-- terhubung ke repo ini. Jalankan hanya setelah membuat project dan
-- membaca docs/SUPABASE.md.
--
-- Prinsip:
--   1. Better Auth memiliki tabel identitasnya (user, session, account,
--      verification) dari migrasinya sendiri. File ini tidak membuat
--      tabel user kedua; tabel bisnis merujuk user.id lewat owner_id.
--   2. RLS aktif default-deny di semua tabel, policy owner-only sebagai
--      pertahanan berlapis untuk akses client dengan JWT sub = user id.
--   3. Akses utama lewat server (service role melewati RLS), jadi
--      otorisasi owner WAJIB dicek di server pada setiap query.
--   4. Bucket Storage untuk file user = privat, akses signed URL dari
--      server setelah cek otorisasi.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id text primary key,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.catalog_items (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  name text not null, kind text not null check (kind in ('component','skill')), description text, install_command text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists catalog_items_owner_idx
  on public.catalog_items (owner_id, created_at desc);

create table if not exists public.favorites (
  id uuid primary key default gen_random_uuid(),
  owner_id text not null,
  catalog_item_id uuid not null references public.catalog_items(id) on delete cascade,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists favorites_owner_idx
  on public.favorites (owner_id, created_at desc);

alter table public.profiles enable row level security;

create policy "profiles owner select" on public.profiles
  for select using (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner insert" on public.profiles
  for insert with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner update" on public.profiles
  for update using (id = (auth.jwt() ->> 'sub'))
  with check (id = (auth.jwt() ->> 'sub'));
create policy "profiles owner delete" on public.profiles
  for delete using (id = (auth.jwt() ->> 'sub'));

alter table public.catalog_items enable row level security;

create policy "catalog_items owner select" on public.catalog_items
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner insert" on public.catalog_items
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner update" on public.catalog_items
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "catalog_items owner delete" on public.catalog_items
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

alter table public.favorites enable row level security;

create policy "favorites owner select" on public.favorites
  for select using (owner_id = (auth.jwt() ->> 'sub'));
create policy "favorites owner insert" on public.favorites
  for insert with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "favorites owner update" on public.favorites
  for update using (owner_id = (auth.jwt() ->> 'sub'))
  with check (owner_id = (auth.jwt() ->> 'sub'));
create policy "favorites owner delete" on public.favorites
  for delete using (owner_id = (auth.jwt() ->> 'sub'));

-- Tanpa JWT ber-klaim sub yang cocok, anon key polos tidak punya akses
-- (default-deny). Tabel Better Auth jangan diekspos ke anon/authenticated;
-- aktifkan RLS tanpa policy publik di tabel-tabel itu.
