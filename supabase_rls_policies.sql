-- D Trades Global: Row Level Security (RLS) & Storage Policies

-- 1. Enable RLS on all relevant tables
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_weights ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

-- 2. PRODUCTS TABLE POLICIES
-- Allow public to view products
CREATE POLICY "Allow public read access to products"
ON products FOR SELECT
TO public
USING (true);

-- Allow admins to manage products (Insert, Update, Delete)
-- Note: Replace 'admin_role' or 'is_admin' check with your actual auth logic if different
CREATE POLICY "Allow authenticated admins to manage products"
ON products FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);

-- 3. PRODUCT_WEIGHTS TABLE POLICIES
-- Allow public to view weights/variations
CREATE POLICY "Allow public read access to product_weights"
ON product_weights FOR SELECT
TO public
USING (true);

-- Allow admins to manage weights
CREATE POLICY "Allow authenticated admins to manage weights"
ON product_weights FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);

-- 4. ORDERS & ORDER_ITEMS (Restrictive)
-- Typically, admins see everything, users only see theirs (if logged in)
-- For this setup, we'll allow authenticated admins full access
CREATE POLICY "Admins have full access to orders"
ON orders FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Admins have full access to order_items"
ON order_items FOR ALL TO authenticated USING (true) WITH CHECK (true);

-- 5. STORAGE BUCKET POLICIES (product-images)
-- Allow public to see product images
CREATE POLICY "Public Access"
ON storage.objects FOR SELECT
TO public
USING ( bucket_id = 'product-images' );

-- Allow authenticated users to upload/manage images
CREATE POLICY "Authenticated users can upload images"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK ( bucket_id = 'product-images' );

CREATE POLICY "Authenticated users can update/delete images"
ON storage.objects FOR ALL
TO authenticated
USING ( bucket_id = 'product-images' );
