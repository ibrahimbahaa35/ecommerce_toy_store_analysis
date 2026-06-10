
--Initializing the database
CREATE DATABASE toy_store_maven_factory_analysis;

-- 1. Creating product table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    product_name VARCHAR(255)
);

-- 2. Creating website sessions table
CREATE TABLE website_sessions (
    website_session_id INT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INT,
    is_repeat_session BOOLEAN,
    utm_source VARCHAR(255),
    utm_campaign VARCHAR(255),
    utm_content VARCHAR(255),
    device_type VARCHAR(255),
    http_referer VARCHAR(255)
);

-- 3. Creating orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY, 
    user_id INT, 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    website_session_id INT,
    primary_product_id INT,
    item_purchased INT,
    price_used DECIMAL(10, 2),
    cogs_used DECIMAL(10, 2),
    FOREIGN KEY (primary_product_id) REFERENCES products(product_id),
    FOREIGN KEY (website_session_id) REFERENCES website_sessions(website_session_id)
);

-- 4. Creating order items table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_id INT,
    product_id INT,
    is_primary_item BOOLEAN,
    price_used DECIMAL(10, 2),
    cogs_used DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 5. Creating website page views table
CREATE TABLE website_pageviews (
    website_pageview_id INT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    website_session_id INT,
    pageview_url VARCHAR(255),
    FOREIGN KEY (website_session_id) REFERENCES website_sessions(website_session_id)
);

-- 6. Creating order items refunds table
CREATE TABLE order_item_refunds (
    order_item_refund_id INT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_item_id INT,
    order_id INT,
    refund_amount_used DECIMAL(10, 2),
    FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Set all tables' ownership to the current user
ALTER TABLE products OWNER TO postgres;
ALTER TABLE orders OWNER TO postgres;
ALTER TABLE website_sessions OWNER TO postgres;
ALTER TABLE order_items OWNER TO postgres;
ALTER TABLE website_pageviews OWNER TO postgres;
ALTER TABLE order_item_refunds OWNER TO postgres;

-- Creating all indexes for the tables 
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_website_session_id ON orders(website_session_id);
CREATE INDEX idx_orders_primary_product_id ON orders(primary_product_id);
CREATE INDEX idx_website_sessions_user_id ON website_sessions(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_website_pageviews_website_session_id ON website_pageviews(website_session_id);
CREATE INDEX idx_order_item_refunds_order_item_id ON order_item_refunds(order_item_id);
CREATE INDEX idx_order_item_refunds_order_id ON order_item_refunds(order_id);