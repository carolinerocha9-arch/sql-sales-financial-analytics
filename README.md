# SQL Sales Performance & Financial Analytics

**Portfolio case study | SQLite | Finance | FP&A | Sales Operations | Business Intelligence**

A reproducible SQL analytics project using **100% synthetic data** from a fictional Brazilian distributor. It demonstrates relational data modeling, revenue analysis, sales target tracking, gross margin analysis, accounts receivable monitoring, and payment reconciliation. No real client information is included.

## 📊 Interactive Financial Dashboard

Explore the interactive dashboard developed to visualize key financial and commercial performance indicators using synthetic business data.

**[View Live Financial Dashboard](https://carolinerocha9-arch.github.io/sql-sales-financial-analytics/dashboard/)**

### Dashboard Features
- Monthly Revenue Analysis
- Gross Profit & Margin
- Sales Performance by Representative
- Sales Target Attainment
- Accounts Receivable & Overdue Payments
- Geographic Sales Distribution
- Financial KPIs and Business Insights

**Technologies:** SQL, SQLite, HTML, CSS, JavaScript, Data Visualization.

**Turning sales and financial data into actionable business insights through SQL.**

This portfolio project demonstrates how SQL can support financial performance monitoring, commercial decision-making, revenue analysis, and operational efficiency in a simulated distribution business.

## Business questions
- How does revenue evolve month by month?
- Which sales representatives and customers contribute most to sales?
- How do actual sales compare with monthly targets?
- What are the gross profit and gross margin trends?
- How much of the receivables balance is overdue?
- Do payment installments reconcile with invoiced order values?

## Key Analytical Results

The SQL queries were executed against the synthetic dataset using SQLite.

| KPI | Result |
|---|---:|
| Total Gross Revenue | BRL 139,503.00 |
| Completed Orders | 300 |
| Average Order Value | BRL 465.01 |
| Active Customers (90 Days) | 49 |
| Overdue Installment Amount | BRL 27,795.00 |
| Overdue Rate of Due Installments | 21.63% |
| Payment Reconciliation Mismatches | 0 |

### Key Observations

- All 300 sample orders have a Completed status.
- The dataset supports monthly revenue and gross margin analysis.
- The overdue rate is calculated using installments due by December 1, 2026.
- The reconciliation query identified no discrepancies among orders with matching payment records.

*All results are based on synthetic data and are intended for portfolio demonstration only.*

## Dataset
| Table | Description |
|---|---|
| customers | 60 fictional customers and their states |
| salespeople | 5 fictional sales representatives and monthly targets |
| products | 10 fictional products, prices, and costs |
| orders | 300 completed sales orders (Jan–Nov 2026) |
| order_items | Line items and historical unit prices/costs |
| payments | One or two payment installments per order |

**Currency:** BRL (illustrative). **Snapshot date:** December 1, 2026. **Dialect:** SQLite 3.

## How to run (DB Browser for SQLite — no command line required)
1. Install DB Browser for SQLite from https://sqlitebrowser.org/ .
2. Create a new database, e.g. `sales_analytics.db` (do not commit this file).
3. Open **Execute SQL**, paste and run `sql/01_schema.sql`.
4. Use **File > Import > Table from CSV file** to import each CSV from `data/` into its matching existing table. Check **first row contains column names** and match field names/types. Alternatively use the `sqlite3` CLI instructions below.
5. Open **Execute SQL**, paste and run one query at a time from `sql/02_analysis_queries.sql`.

### Command line alternative

From the repository root, using a SQLite version that supports `.import --skip`:

```bash
sqlite3 sales_analytics.db ".read sql/01_schema.sql"
sqlite3 sales_analytics.db ".read sql/03_load_data.sql"
sqlite3 -header -column sales_analytics.db ".read sql/02_analysis_queries.sql"
```

## Metrics and definitions
- **Gross revenue:** Sum of item quantities multiplied by historical sales prices; excludes tax/returns/discounts.
- **Gross profit:** Gross revenue less historical item costs; excludes overhead.
- **Target attainment:** Monthly revenue divided by each salesperson's monthly target.
- **Overdue rate:** Overdue installment amount divided by all installment amounts due by the snapshot date.
- **Active customer:** Customer with an order within 90 days of the snapshot date.
- **Payment reconciliation:** Each order's item total should equal its installment total.

## Validation
The reconciliation query (#12) should return **zero rows**. See `docs/validation.md` for sample checks.

## Repository structure
```text
data/                 Six synthetic CSV tables
sql/01_schema.sql     Relational schema and indexes
sql/02_analysis_queries.sql   Twelve analytical queries
sql/03_load_data.sql  SQLite CLI import commands
docs/validation.md    Checks and caveats
README.md             Project documentation
```

## Limitations
Synthetic dataset designed for a portfolio demonstration, not for actual financial reporting. Prices, costs, targets, statuses, and payment schedules are invented. No taxes, returns, or discounts are modeled. Payment statuses reflect the fixed snapshot date, not live updates.

## About
Created as an independent demonstration of SQL analytics for finance and sales operations.

**Professional portfolio:** https://caroline.auriaconsultoria.com.br/
