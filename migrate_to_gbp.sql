-- Rename base pricing in 'product_weights'
ALTER TABLE product_weights RENAME COLUMN price_inr TO base_price_gbp;

-- Rename caching in 'order_items'
ALTER TABLE order_items RENAME COLUMN unit_price_inr TO unit_price_gbp;
ALTER TABLE order_items RENAME COLUMN subtotal_inr TO subtotal_gbp;

-- Rename aggregates in 'orders'
ALTER TABLE orders RENAME COLUMN subtotal_inr TO subtotal_gbp;
ALTER TABLE orders RENAME COLUMN total_inr TO total_gbp;

-- Drop 'uk_price' column from 'products' as GBP is now the standard base
ALTER TABLE products DROP COLUMN IF EXISTS uk_price;
