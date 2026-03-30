-- ==========================================
-- FIX ORDER RLS SCRIPT (CORRECTED)
-- Run this in your Supabase SQL Editor.
-- Purpose: Allow ANY visitor (public/anon) to place orders.
-- ==========================================

-- 1. Enable Public INSERT for Orders
-- Drop ALL potential variations of conflicting policies to be safe
drop policy if exists "Public can create orders" on orders;
drop policy if exists "Public can insert orders" on orders; -- This corresponds to the name we are about to create
drop policy if exists "Authenticated users can manage orders" on orders;
drop policy if exists "Admins can manage orders" on orders;

-- Allow Anon/Public to INSERT orders
create policy "Public can insert orders" 
on orders for insert 
to public 
with check (true);

-- Allow Admin (Authenticated) to VIEW/UPDATE/DELETE orders
create policy "Admins can manage orders" 
on orders for all 
to authenticated 
using (true) 
with check (true);


-- 2. Enable Public INSERT for Order Items
drop policy if exists "Public can create order items" on order_items;
drop policy if exists "Public can insert order items" on order_items; -- Correct drop matching create
drop policy if exists "Authenticated users can manage order items" on order_items;
drop policy if exists "Admins can manage order items" on order_items;

-- Allow Anon/Public to INSERT items
create policy "Public can insert order items" 
on order_items for insert 
to public 
with check (true);

-- Allow Admin (Authenticated) to VIEW/UPDATE/DELETE items
create policy "Admins can manage order items" 
on order_items for all 
to authenticated 
using (true) 
with check (true);


-- 3. Ensure Products are still viewable by everyone
drop policy if exists "Public can view products" on products;
create policy "Public can view products" 
on products for select 
to public 
using (true);
