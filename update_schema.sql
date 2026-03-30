-- Add converted currency columns to order_items if they don't exist
alter table order_items 
add column if not exists unit_price_converted numeric,
add column if not exists subtotal_converted numeric;

-- Ensure RLS is still correct (just in case)
alter table order_items enable row level security;
