# Validation notes

- All six CSV files load into the SQLite schema.
- Row counts: customers: 60, salespeople: 5, products: 10, orders: 300, order_items: 780, payments: 396.
- All 12 analytical queries execute successfully in SQLite.
- Query 12 (installment reconciliation) returns **0 mismatched orders**.
- Date-based receivables measures use the **2026-12-01** snapshot.
- Synthetic financial amounts are not real client results.
- A single order can have multiple items and installments: aggregate these separately to avoid join multiplication.
