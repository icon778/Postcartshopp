-- Run this entire script in Supabase -> SQL Editor -> New Query

-- 1. Templates table
create table if not exists public.templates (
  id text primary key,
  title text not null,
  category text not null,
  price integer not null default 0,
  discount integer not null default 0,
  description text default '',
  show_edit boolean not null default true,
  popular boolean not null default false,
  html text not null,
  comments jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

-- 2. Generated Links & Payment Receipts table
create table if not exists public.links (
  id text primary key,
  template_id text not null,
  template_title text not null,
  user_email text not null,
  amount integer not null default 0,
  status text not null default 'Pending',
  receipt_url text default '',
  html text not null,
  created_at timestamptz not null default now(),
  approved_at timestamptz
);

alter table public.links add column if not exists approved_at timestamptz;

-- 3. App Settings table (single row id = 1)
create table if not exists public.app_settings (
  id integer primary key,
  site_name text not null default 'Postcardshop',
  logo_url text default '',
  owner_tg text default 'https://t.me/postcardshop',
  tg_channel text default 'https://t.me/postcardshop_channel',
  tg_bot text default 'https://t.me/postcardshop_bot',
  tiktok text default 'https://www.tiktok.com/@postcardshop',
  order_tg_link text default 'https://t.me/postcardshop',
  kpay_name text default 'Postcardshop Official',
  kpay_phone text default '09 777 123 456',
  wave_name text default 'Postcardshop Official',
  wave_phone text default '09 777 123 456',
  aya_name text default 'Postcardshop Official',
  aya_phone text default '09 777 123 456',
  privacy_text text default 'We respect your privacy. Uploaded payment receipts and customized postcard links are used solely to verify orders and host your digital cards securely.'
);

insert into public.app_settings (id) values (1) on conflict (id) do nothing;

-- 4. Users table
create table if not exists public.app_users (
  email text primary key,
  name text not null,
  banned boolean not null default false,
  created_at timestamptz not null default now()
);

-- 5. Notifications table
create table if not exists public.notifications (
  id text primary key,
  title text not null,
  message text not null,
  require_accept boolean not null default false,
  created_at timestamptz not null default now()
);

-- Enable Row Level Security (RLS) with public policies for static frontend
alter table public.templates enable row level security;
alter table public.links enable row level security;
alter table public.app_settings enable row level security;
alter table public.app_users enable row level security;
alter table public.notifications enable row level security;

create policy "Public access templates" on public.templates for all using (true) with check (true);
create policy "Public access links" on public.links for all using (true) with check (true);
create policy "Public access settings" on public.app_settings for all using (true) with check (true);
create policy "Public access users" on public.app_users for all using (true) with check (true);
create policy "Public access notifications" on public.notifications for all using (true) with check (true);

-- 6. Storage Bucket for Payment Receipts
insert into storage.buckets (id, name, public)
values ('receipts', 'receipts', true)
on conflict (id) do nothing;

create policy "Public read receipts" on storage.objects
for select using (bucket_id = 'receipts');

create policy "Public upload receipts" on storage.objects
for insert with check (bucket_id = 'receipts');
