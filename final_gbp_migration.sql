-- 1. Migrate product_weights table
-- Rename price_inr to base_price_gbp if it exists
DO $$ 
BEGIN 
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'product_weights' AND column_name = 'price_inr') THEN
    ALTER TABLE product_weights RENAME COLUMN price_inr TO base_price_gbp;
  END IF;
END $$;

-- 2. Migrate order_items table
DO $$ 
BEGIN 
  -- unit_price_inr -> unit_price_gbp
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'order_items' AND column_name = 'unit_price_inr') THEN
    ALTER TABLE order_items RENAME COLUMN unit_price_inr TO unit_price_gbp;
  END IF;
  -- subtotal_inr -> subtotal_gbp
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'order_items' AND column_name = 'subtotal_inr') THEN
    ALTER TABLE order_items RENAME COLUMN subtotal_inr TO subtotal_gbp;
  END IF;
END $$;

-- 3. Migrate orders table
DO $$ 
BEGIN 
  -- subtotal_inr -> subtotal_gbp
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'orders' AND column_name = 'subtotal_inr') THEN
    ALTER TABLE orders RENAME COLUMN subtotal_inr TO subtotal_gbp;
  END IF;
  -- total_inr -> total_gbp
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'orders' AND column_name = 'total_inr') THEN
    ALTER TABLE orders RENAME COLUMN total_inr TO total_gbp;
  END IF;
END $$;

-- 4. Cleanup products table
ALTER TABLE products DROP COLUMN IF EXISTS uk_price;
ALTER TABLE products DROP COLUMN IF EXISTS "ukPrice";
