-- Run in sqlite3 CLI from repository root: .read sql/03_load_data.sql
.mode csv
.import --skip 1 data/customers.csv customers
.import --skip 1 data/salespeople.csv salespeople
.import --skip 1 data/products.csv products
.import --skip 1 data/orders.csv orders
.import --skip 1 data/order_items.csv order_items
.import --skip 1 data/payments.csv payments
