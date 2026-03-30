# Supabase Backend Mapping Blueprint

## Overview
This document outlines the mapping between the Frontend Types (TypeScript) and the Supabase Backend Tables (PostgreSQL). It serves as a reference for developers and for future backend maintenance.

## 1. Tables & Schema

### `products`
| Column | Type | Description |
|---|---|---|
| `id` | uuid (PK) | Unique Product ID |
| `name` | text | Product Name |
| `category` | text | Category (spices, powder, etc) |
| `description` | text | HTML/Text description |
| `image_url` | text | Public URL from Storage |
| `in_stock` | boolean | Stock status |
| `base_currency` | text | Default 'INR' |

**Frontend Mapping**: `Product` interface in `productStore.ts`.

### `product_weights`
| Column | Type | Description |
|---|---|---|
| `id` | uuid (PK) | Unique ID |
| `product_id` | uuid (FK) | Link to `products.id` |
| `weight_kg` | numeric | Weight value |
| `price_inr` | numeric | Price for this weight |

**Frontend Mapping**: `ProductVariation` interface (mapped as `variations` array in `Product`).

### `orders`
| Column | Type | Description |
|---|---|---|
| `id` | uuid (PK) | Unique Order ID |
| `order_number` | text | Human readable ID (ORD-240101-ABCD) |
| `status` | text | Order Status (pending, shipped, etc) |
| `full_name` | text | Customer Name |
| `email` | text | Customer Email |
| `mobile_number` | text | Customer Phone |
| `subtotal_inr` | numeric | Base subtotal |
| `total_inr` | numeric | Base total |
| `country` | text | Customer Country |
| `currency` | text | Transaction Currency |
| `exchange_rate` | numeric | Rate used at time of order |
| `total_converted`| numeric | Total in foreign currency |

**Frontend Mapping**: `Order` interface in `orderStore.ts`.

### `order_items`
| Column | Type | Description |
|---|---|---|
| `id` | uuid (PK) | Unique ID |
| `order_id` | uuid (FK) | Link to `orders.id` |
| `product_id` | uuid (FK) | Link to `products.id` |
| `product_name` | text | Snapshot of name at time of order |
| `selected_weight_kg`| numeric | Weight variant chosen |
| `quantity_kg` | numeric | Qty purchased |
| `unit_price_inr`| numeric | Snapshot of price |

**Frontend Mapping**: `OrderItem` interface.

### `settings`
| Column | Type | Description |
|---|---|---|
| `id` | uuid (PK) | Singleton ID |
| `usd_rate` | numeric | Exchange Rate |
| `gbp_rate` | numeric | Exchange Rate |
| `...` | ... | Other currencies |

## 2. API Functions (Frontend)

The frontend interacts with Supabase via `src/integrations/supabase/client.ts`.

### Products
- **List**: `supabase.from('products').select('*, product_weights(*)')`
- **Add**: `supabase.from('products').insert(...)` + `storage.upload(...)`
- **Update**: `supabase.from('products').update(...)`
- **Delete**: `supabase.from('products').delete().eq('id', ...)`

### Orders
- **Create**: `supabase.from('orders').insert(...)` -> `supabase.from('order_items').insert(...)`
- **List (Admin)**: `supabase.from('orders').select('*, order_items(*)')`
- **Update Status**: `supabase.from('orders').update({status: ...})`

### Storage
- **Bucket**: `product-images`
- **Path**: `products/{productId}/{timestamp}-{filename}`
- **Public URL**: `supabase.storage.from('product-images').getPublicUrl(...)`

## 3. Row Level Security (RLS)

- **Public**: Can READ products, settings. Can CREATE orders.
- **Admin**: Can CRUD products, READ/UPDATE orders, UPDATE settings.
- **Admin Check**: `auth.jwt() -> app_metadata -> role == 'admin'`

