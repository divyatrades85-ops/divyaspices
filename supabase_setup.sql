-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- PRODCTS TABLE
create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  description text,
  image_url text,
  in_stock boolean default true,
  base_currency text default 'INR',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- PRODUCT WEIGHTS / VARIATIONS
create table if not exists product_weights (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references products(id) on delete cascade,
  weight_kg numeric not null,
  price_inr numeric not null,
  created_at timestamptz default now(),
  unique(product_id, weight_kg)
);

-- ORDERS TABLE
create table if not exists orders (
  id uuid primary key default gen_random_uuid(),
  order_number text unique,
  status text default 'pending',
  full_name text not null,
  email text,
  mobile_number text not null,
  country text,
  currency text default 'INR',
  exchange_rate numeric,
  subtotal_inr numeric not null,
  total_inr numeric not null,
  subtotal_converted numeric,
  total_converted numeric,
  created_at timestamptz default now()
);

-- ORDER ITEMS TABLE
create table if not exists order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid references orders(id) on delete cascade,
  product_id uuid references products(id),
  product_name text not null,
  image_url text,
  selected_weight_kg numeric not null,
  quantity_kg numeric not null,
  unit_price_inr numeric not null,
  subtotal_inr numeric not null
);

-- SETTINGS TABLE
create table if not exists settings (
  id uuid primary key default gen_random_uuid(),
  hero_banner_image_url text,
  whatsapp_number text,
  support_email text,
  usd_rate numeric default 0,
  gbp_rate numeric default 0,
  aed_rate numeric default 0,
  myr_rate numeric default 0,
  sgd_rate numeric default 0,
  updated_at timestamptz default now()
);

-- Insert default settings if empty
insert into settings (id, usd_rate, gbp_rate, aed_rate, myr_rate, sgd_rate)
select gen_random_uuid(), 0, 0, 0, 0, 0
where not exists (select 1 from settings);

-- RLS POLICIES
alter table products enable row level security;
alter table product_weights enable row level security;
alter table orders enable row level security;
alter table order_items enable row level security;
alter table settings enable row level security;

-- Public READ Access
create policy "Public can view products" on products for select using (true);
create policy "Public can view weights" on product_weights for select using (true);
create policy "Public can view settings" on settings for select using (true);

-- Public WRITE Access (Orders)
create policy "Public can create orders" on orders for insert with check (true);
create policy "Public can create order items" on order_items for insert with check (true);

-- Admin FULL Access
-- Assumes admin users have app_metadata: { role: 'admin' }
create policy "Admins can do everything on products" on products for all using (auth.jwt() -> 'app_metadata' ->> 'role' = 'admin');
create policy "Admins can do everything on weights" on product_weights for all using (auth.jwt() -> 'app_metadata' ->> 'role' = 'admin');
create policy "Admins can view/update orders" on orders for all using (auth.jwt() -> 'app_metadata' ->> 'role' = 'admin');
create policy "Admins can view/update order items" on order_items for all using (auth.jwt() -> 'app_metadata' ->> 'role' = 'admin');
create policy "Admins can update settings" on settings for update using (auth.jwt() -> 'app_metadata' ->> 'role' = 'admin');

-- STORAGE: product-images bucket
-- (You must create the bucket manually in Supabase Dashboard as SQL cannot create buckets directly usually, but policies can be set)
-- Bucket: 'product-images' (public)
