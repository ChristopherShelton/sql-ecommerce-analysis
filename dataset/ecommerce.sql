-- Drop tables if they already exist (for reruns)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- Customers table
CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    first_name    TEXT NOT NULL,
    last_name     TEXT NOT NULL,
    gender        TEXT CHECK (gender IN ('Male', 'Female')),
    age           INTEGER,
    signup_date   DATE
);

-- Products table
CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT NOT NULL,
    category      TEXT NOT NULL,
    unit_cost     REAL NOT NULL
);

-- Orders table
CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL,
    order_date    DATE NOT NULL,
    payment_method TEXT NOT NULL,
    order_status  TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order items table
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL,
    product_id    INTEGER NOT NULL,
    quantity      INTEGER NOT NULL,
    price         REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Seed customers
INSERT INTO customers (customer_id, first_name, last_name, gender, age, signup_date) VALUES
(1, 'Alice',   'Johnson', 'Female', 29, '2023-01-05'),
(2, 'Bob',     'Smith',   'Male',   35, '2023-01-10'),
(3, 'Carol',   'Davis',   'Female', 42, '2023-02-02'),
(4, 'Daniel',  'Lee',     'Male',   51, '2023-02-15'),
(5, 'Eva',     'Martinez','Female', 24, '2023-03-01'),
(6, 'Frank',   'Brown',   'Male',   47, '2023-03-20'),
(7, 'Grace',   'Wilson',  'Female', 38, '2023-04-05'),
(8, 'Henry',   'Taylor',  'Male',   60, '2023-04-18'),
(9, 'Isabel',  'Anderson','Female', 33, '2023-05-03'),
(10,'Jack',    'Thomas',  'Male',   28, '2023-05-15');

-- Seed products
INSERT INTO products (product_id, product_name, category, unit_cost) VALUES
(1, 'Wireless Mouse',        'Electronics', 18.00),
(2, 'Mechanical Keyboard',   'Electronics', 45.00),
(3, 'Noise-Cancelling Headphones', 'Electronics', 85.00),
(4, 'Running Shoes',         'Sportswear', 60.00),
(5, 'Yoga Mat',              'Sportswear', 22.00),
(6, 'Coffee Maker',          'Home',       40.00),
(7, 'Blender',               'Home',       35.00),
(8, 'Desk Lamp',             'Home',       20.00);

-- Seed orders
INSERT INTO orders (order_id, customer_id, order_date, payment_method, order_status) VALUES
(1,  1, '2023-03-01', 'Credit Card', 'Completed'),
(2,  2, '2023-03-02', 'PayPal',      'Completed'),
(3,  3, '2023-03-05', 'Credit Card', 'Completed'),
(4,  1, '2023-03-10', 'Credit Card', 'Completed'),
(5,  4, '2023-03-12', 'Debit Card',  'Completed'),
(6,  5, '2023-03-15', 'PayPal',      'Completed'),
(7,  6, '2023-03-18', 'Credit Card', 'Completed'),
(8,  7, '2023-03-21', 'Debit Card',  'Completed'),
(9,  8, '2023-03-25', 'Credit Card', 'Completed'),
(10, 9, '2023-03-28', 'PayPal',      'Completed'),
(11, 2, '2023-04-02', 'Credit Card', 'Completed'),
(12, 3, '2023-04-06', 'Debit Card',  'Completed'),
(13, 4, '2023-04-09', 'Credit Card', 'Completed'),
(14, 5, '2023-04-12', 'PayPal',      'Completed'),
(15, 6, '2023-04-15', 'Credit Card', 'Completed');

-- Seed order items
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price) VALUES
(1,  1, 1, 1, 20.00),
(2,  1, 4, 1, 65.00),
(3,  2, 2, 1, 50.00),
(4,  2, 5, 2, 25.00),
(5,  3, 3, 1, 90.00),
(6,  3, 6, 1, 42.00),
(7,  4, 1, 2, 19.00),
(8,  4, 8, 1, 22.00),
(9,  5, 4, 1, 60.00),
(10, 5, 7, 1, 38.00),
(11, 6, 5, 1, 23.00),
(12, 6, 6, 1, 41.00),
(13, 7, 3, 1, 88.00),
(14, 7, 2, 1, 47.00),
(15, 8, 4, 1, 59.00),
(16, 8, 1, 1, 18.00),
(17, 9, 6, 1, 39.00),
(18, 9, 8, 2, 21.00),
(19, 10,7, 1, 36.00),
(20, 10,5, 1, 22.00),
(21, 11,2, 1, 46.00),
(22, 11,1, 1, 19.00),
(23, 12,3, 1, 87.00),
(24, 13,4, 1, 61.00),
(25, 14,5, 2, 24.00),
(26, 15,6, 1, 40.00);