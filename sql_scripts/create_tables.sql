-- Hub for Customers: Unique business keys with hash
CREATE TABLE IF NOT EXISTS hub_customer (
    customer_hash TEXT PRIMARY KEY,  -- MD5 hash of customer_id
    customer_id TEXT NOT NULL,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL
);

-- Satellite for Customer attributes (history via load_date)
CREATE TABLE IF NOT EXISTS sat_customer (
    customer_hash TEXT NOT NULL,
    customer_name TEXT,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL,
    PRIMARY KEY (customer_hash, load_date),
    FOREIGN KEY (customer_hash) REFERENCES hub_customer(customer_hash)
);

-- Hub for Products
CREATE TABLE IF NOT EXISTS hub_product (
    product_hash TEXT PRIMARY KEY,  -- MD5 hash of product_id
    product_id TEXT NOT NULL,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL
);

-- Satellite for Product attributes
CREATE TABLE IF NOT EXISTS sat_product (
    product_hash TEXT NOT NULL,
    product_name TEXT,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL,
    PRIMARY KEY (product_hash, load_date),
    FOREIGN KEY (product_hash) REFERENCES hub_product(product_hash)
);

-- Link for Orders (connects Customer and Product hubs)
CREATE TABLE IF NOT EXISTS link_order (
    order_hash TEXT PRIMARY KEY,  -- MD5 hash of composite key (customer_id + product_id + order_date)
    customer_hash TEXT NOT NULL,
    product_hash TEXT NOT NULL,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL,
    FOREIGN KEY (customer_hash) REFERENCES hub_customer(customer_hash),
    FOREIGN KEY (product_hash) REFERENCES hub_product(product_hash)
);

-- Satellite for Order details
CREATE TABLE IF NOT EXISTS sat_order (
    order_hash TEXT NOT NULL,
    order_date DATE,
    quantity INTEGER,
    load_date DATETIME NOT NULL,
    record_source TEXT NOT NULL,
    PRIMARY KEY (order_hash, load_date),
    FOREIGN KEY (order_hash) REFERENCES link_order(order_hash)
);