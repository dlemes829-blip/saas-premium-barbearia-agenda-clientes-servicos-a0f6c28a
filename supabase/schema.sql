-- Supabase schema for SaaS premium barbearia agenda, clientes, servicos, cai
create extension if not exists pgcrypto;

create table if not exists public.saas_premium_barbearia_agenda_clientes_servicos__workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.saas_premium_barbearia_agenda_clientes_servicos__items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.saas_premium_barbearia_agenda_clientes_servicos__workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.saas_premium_barbearia_agenda_clientes_servicos__activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.saas_premium_barbearia_agenda_clientes_servicos__workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.saas_premium_barbearia_agenda_clientes_servicos__workspaces enable row level security;
alter table public.saas_premium_barbearia_agenda_clientes_servicos__items enable row level security;
alter table public.saas_premium_barbearia_agenda_clientes_servicos__activity enable row level security;

create policy "saas_premium_barbearia_agenda_clientes_servicos__workspaces_read" on public.saas_premium_barbearia_agenda_clientes_servicos__workspaces for select using (true);
create policy "saas_premium_barbearia_agenda_clientes_servicos__items_read" on public.saas_premium_barbearia_agenda_clientes_servicos__items for select using (true);
create policy "saas_premium_barbearia_agenda_clientes_servicos__activity_read" on public.saas_premium_barbearia_agenda_clientes_servicos__activity for select using (true);
