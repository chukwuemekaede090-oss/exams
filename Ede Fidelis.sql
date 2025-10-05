
Tables:

customers(id, name, email)

products(id, name, price)

orders(id, customer_id, product_id, quantity, date)

CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT
);

CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    price REAL
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    date TEXT,
    FOREIGN KEY(customer_id) REFERENCES customers(id),
    FOREIGN KEY(product_id) REFERENCES products(id)
);

-- Alter products table (add new column)
ALTER TABLE products ADD COLUMN stock INTEGER;

-- Insert sample data
INSERT INTO customers VALUES (1, 'Emeka', 'emeka@email.com');
INSERT INTO customers VALUES (2, 'Ede', 'ede@email.com');

INSERT INTO products VALUES (1, 'Soap', 2.5, 50);
INSERT INTO products VALUES (2, 'Bread', 1.2, 100);
INSERT INTO products VALUES (3, 'Milk', 3.0, 80);

INSERT INTO orders VALUES (1, 1, 2, 3, '2025-10-01');
INSERT INTO orders VALUES (2, 2, 1, 2, '2025-10-02');

-- Queries
-- Get orders made by Emeka
SELECT o.id, p.name, o.quantity, o.date
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN products p ON o.product_id = p.id
WHERE c.name = 'Emeka';

-- Total number of orders
SELECT COUNT(*) FROM orders;

-- Total revenue
SELECT SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.id;

-- INNER JOIN (order details)
SELECT c.name, p.name, o.quantity, (p.price*o.quantity) AS total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON o.product_id = p.id;

-- LEFT JOIN (all products + any related order)
SELECT p.name, o.quantity
FROM products p
LEFT JOIN orders o ON p.id = o.product_id;