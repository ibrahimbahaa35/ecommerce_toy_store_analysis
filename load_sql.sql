TRUNCATE TABLE products, website_sessions, orders, order_items, website_pageviews, order_item_refunds CASCADE;
-- 1. Load products
COPY products(product_id, created_at, product_name)
FROM 'C:/Maven+Fuzzy+Factory/products.csv'
DELIMITER ',' CSV HEADER;

-- 2. Load website_sessions
COPY website_sessions(website_session_id, created_at, user_id, is_repeat_session, utm_source, utm_campaign, utm_content, device_type, http_referer)
FROM 'C:/Maven+Fuzzy+Factory/website_sessions.csv'
DELIMITER ',' CSV HEADER;

-- 3. Load orders
COPY orders(order_id, created_at, user_id, website_session_id, primary_product_id, item_purchased, price_used, cogs_used)
FROM 'C:/Maven+Fuzzy+Factory/orders.csv'
DELIMITER ',' CSV HEADER;

-- 4. Load order_items
COPY order_items(order_item_id, created_at, order_id, product_id, is_primary_item, price_used, cogs_used)
FROM 'C:/Maven+Fuzzy+Factory/order_items.csv'
DELIMITER ',' CSV HEADER;

-- 5. Load website_pageviews
COPY website_pageviews(website_pageview_id, created_at, website_session_id, pageview_url)
FROM 'C:/Maven+Fuzzy+Factory/website_pageviews.csv'
DELIMITER ',' CSV HEADER;

-- 6. Load order_item_refunds
COPY order_item_refunds(order_item_refund_id, created_at, order_item_id, order_id, refund_amount_used)
FROM 'C:/Maven+Fuzzy+Factory/order_item_refunds.csv'
DELIMITER ',' CSV HEADER;