-- If you prefer to allow deleting products even if they have been ordered, 
-- you can run this script in your Supabase SQL Editor.
-- This changes the foreign key to SET NULL instead of restricting deletion.
-- Since order_items already saves a snapshot of the product name and price, 
-- historical orders will remain intact even if the product_id becomes NULL.

ALTER TABLE order_items
DROP CONSTRAINT IF EXISTS order_items_product_id_fkey;

ALTER TABLE order_items
ADD CONSTRAINT order_items_product_id_fkey
    FOREIGN KEY (product_id)
    REFERENCES products(id)
    ON DELETE SET NULL;
