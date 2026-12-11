-- Supabase > SQL Editor me ye poora paste karke RUN karo
create table if not exists public.orders (
  id          text primary key,                 -- 10 char random order code (WF-XXXXXXXXXX)
  created_at  timestamptz not null default now(),
  decided_at  timestamptz,
  status      text not null default 'pending'
              check (status in ('pending','approved','rejected')),
  tier        text not null check (tier in ('standard','bundle','premium')),
  price       int  not null,
  format      text not null,
  msg         int  not null default 0,
  cards       jsonb not null                    -- [{name, theme, tier}]
);

create index if not exists orders_status_created_idx on public.orders (status, created_at desc);

-- RLS ON + koi policy nahi = browser se direct DB access band.
-- Sirf hamare server (service key) hi read/write kar sakta hai.
alter table public.orders enable row level security;
