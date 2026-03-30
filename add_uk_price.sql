-- Add uk_price to the products table
ALTER TABLE products ADD COLUMN IF NOT EXISTS uk_price numeric(10, 2);
