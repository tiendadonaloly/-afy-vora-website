-- AFYVORA STORE — esquema inicial de referencia (NO EJECUTAR AÚN)
-- Se aplicará únicamente a un proyecto Supabase nuevo, aislado y aprobado.
-- RLS y políticas se definirán y probarán antes de habilitar acceso desde la web.

create table public.products (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  description text not null default '',
  price numeric(12,2) not null check (price >= 0),
  currency text not null default 'USD',
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.orders (
  id uuid primary key default gen_random_uuid(),
  public_reference text not null unique,
  customer_name text not null,
  customer_email text not null,
  customer_whatsapp text,
  status text not null default 'pending_payment'
    check (status in ('pending_payment','paid_approved','delivered','cancelled')),
  currency text not null,
  total numeric(12,2) not null check (total >= 0),
  approved_by uuid references auth.users(id),
  approved_at timestamptz,
  delivered_at timestamptz,
  created_at timestamptz not null default now()
);

create table public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid references public.products(id),
  product_name_snapshot text not null,
  unit_price numeric(12,2) not null check (unit_price >= 0),
  quantity integer not null check (quantity > 0),
  line_total numeric(12,2) not null check (line_total >= 0)
);

create table public.deliverables (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  storage_path text not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.admin_audit_log (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  admin_user_id uuid references auth.users(id),
  action text not null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

-- IMPORTANTE: este archivo es un borrador de diseño, no una migración.
-- No habilitar Data API ni desplegar hasta completar políticas RLS,
-- funciones seguras de servidor, control anti-abuso y pruebas.
