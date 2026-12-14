-- SQLite 3 compatible schema. All amounts are illustrative BRL.
PRAGMA foreign_keys = ON;
CREATE TABLE customers (customer_id INTEGER PRIMARY KEY, customer_name TEXT NOT NULL, state TEXT NOT NULL, signup_date TEXT NOT NULL);
CREATE TABLE salespeople (salesperson_id INTEGER PRIMARY KEY, salesperson_name TEXT NOT NULL, monthly_target REAL NOT NULL);
CREATE TABLE products (product_id INTEGER PRIMARY KEY, product_name TEXT NOT NULL, category TEXT NOT NULL, unit_price REAL NOT NULL, unit_cost REAL NOT NULL);
CREATE TABLE orders (order_id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES customers(customer_id), salesperson_id INTEGER NOT NULL REFERENCES salespeople(salesperson_id), order_date TEXT NOT NULL, status TEXT NOT NULL);
CREATE TABLE order_items (item_id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL REFERENCES orders(order_id), product_id INTEGER NOT NULL REFERENCES products(product_id), quantity INTEGER NOT NULL, unit_price REAL NOT NULL, unit_cost REAL NOT NULL);
CREATE TABLE payments (payment_id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL REFERENCES orders(order_id), due_date TEXT NOT NULL, amount REAL NOT NULL, payment_status TEXT NOT NULL CHECK(payment_status IN ('Paid','Overdue','Pending')), paid_date TEXT);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_salesperson ON orders(salesperson_id);
CREATE INDEX idx_payments_due ON payments(due_date);
