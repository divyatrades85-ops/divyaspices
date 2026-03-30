-- 1. DROP OLD TABLES (IF EXISTS) to prevent conflicts during migration
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;

-- 2. CREATE NEW ORDERS TABLE
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_name TEXT NOT NULL,
    customer_email TEXT NOT NULL,
    customer_phone TEXT NOT NULL,
    address TEXT NOT NULL,
    products JSONB NOT NULL,
    total_amount NUMERIC NOT NULL,
    payment_method TEXT NOT NULL,
    payment_status TEXT DEFAULT 'pending' NOT NULL,
    order_status TEXT DEFAULT 'new' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. ENABLE ROW LEVEL SECURITY
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- 4. RLS POLICIES
-- Allow public (customers) to place orders
CREATE POLICY "Allow public insert (checkout)"
    ON orders FOR INSERT
    TO public
    WITH CHECK (true);

-- Allow authenticated admins to view all orders
CREATE POLICY "Allow authenticated select (admin)"
    ON orders FOR SELECT
    TO authenticated
    USING (true);

-- Allow authenticated admins to update order/payment statuses
CREATE POLICY "Allow authenticated update (admin)"
    ON orders FOR UPDATE
    TO authenticated
    USING (true)
    WITH CHECK (true);

-- Allow authenticated admins to delete
CREATE POLICY "Allow authenticated delete (admin)"
    ON orders FOR DELETE
    TO authenticated
    USING (true);
