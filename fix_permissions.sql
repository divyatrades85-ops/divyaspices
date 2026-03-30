-- ==========================================
-- FIX PERMISSIONS SCRIPT
-- Run this in your Supabase SQL Editor to clear the 42501 error.
-- ==========================================

-- 1. Drop existing strict Admin policies
drop policy if exists "Admins can do everything on products" on products;
drop policy if exists "Admins can do everything on weights" on product_weights;
drop policy if exists "Admins can view/update orders" on orders;
drop policy if exists "Admins can view/update order items" on order_items;
drop policy if exists "Admins can update settings" on settings;

-- 2. Create looser "Authenticated" policies (Suitable for this Dev/Admin-only app)
-- This allows ANY user who is logged in to Add/Update/Delete products.

-- Products
create policy "Authenticated users can manage products" 
on products for all 
to authenticated 
using (true) 
with check (true);

-- Product Weights
create policy "Authenticated users can manage weights" 
on product_weights for all 
to authenticated 
using (true) 
with check (true);

-- Orders (Admins need to view/update all)
create policy "Authenticated users can manage orders" 
on orders for all 
to authenticated 
using (true)
with check (true);

-- Order Items
create policy "Authenticated users can manage order items" 
on order_items for all 
to authenticated 
using (true)
with check (true);

-- Settings
create policy "Authenticated users can manage settings" 
on settings for all 
to authenticated 
using (true) 
with check (true);
