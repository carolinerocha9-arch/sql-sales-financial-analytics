-- 1. Monthly gross revenue (completed orders)
SELECT substr(o.order_date,1,7) AS month, ROUND(SUM(oi.quantity * oi.unit_price),2) AS gross_revenue_brl
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.status='Completed' GROUP BY month ORDER BY month;

-- 2. Monthly gross profit and margin (before overhead, tax, returns)
SELECT substr(o.order_date,1,7) AS month,
 ROUND(SUM(oi.quantity*(oi.unit_price-oi.unit_cost)),2) AS gross_profit_brl,
 ROUND(100.0*SUM(oi.quantity*(oi.unit_price-oi.unit_cost))/NULLIF(SUM(oi.quantity*oi.unit_price),0),2) AS gross_margin_pct
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY month ORDER BY month;

-- 3. Salesperson ranking for November 2026
SELECT s.salesperson_name, ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue_brl
FROM salespeople s JOIN orders o ON s.salesperson_id=o.salesperson_id
JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_date >= '2026-11-01' AND o.order_date < '2026-12-01'
GROUP BY s.salesperson_id ORDER BY revenue_brl DESC;

-- 4. November target attainment (includes reps with zero sales)
WITH november AS (SELECT o.salesperson_id, SUM(oi.quantity*oi.unit_price) AS revenue
 FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
 WHERE o.order_date >= '2026-11-01' AND o.order_date < '2026-12-01' GROUP BY o.salesperson_id)
SELECT s.salesperson_name,s.monthly_target,ROUND(COALESCE(n.revenue,0),2) AS actual_revenue_brl,
 ROUND(100.0*COALESCE(n.revenue,0)/NULLIF(s.monthly_target,0),2) AS target_attainment_pct
FROM salespeople s LEFT JOIN november n ON s.salesperson_id=n.salesperson_id ORDER BY target_attainment_pct DESC;

-- 5. Top 10 customers by revenue
SELECT c.customer_name,c.state,ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue_brl
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY c.customer_id ORDER BY revenue_brl DESC LIMIT 10;

-- 6. Revenue by product category
SELECT p.category,ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue_brl
FROM products p JOIN order_items oi ON p.product_id=oi.product_id
GROUP BY p.category ORDER BY revenue_brl DESC;

-- 7. Receivables as of 2026-12-01 (snapshot statuses in sample data)
SELECT payment_status,COUNT(*) AS installment_count,ROUND(SUM(amount),2) AS amount_brl
FROM payments GROUP BY payment_status ORDER BY payment_status;

-- 8. Overdue share of installments due by 2026-12-01
SELECT ROUND(SUM(CASE WHEN payment_status='Overdue' THEN amount ELSE 0 END),2) AS overdue_brl,
 ROUND(SUM(amount),2) AS due_amount_brl,
 ROUND(100.0*SUM(CASE WHEN payment_status='Overdue' THEN amount ELSE 0 END)/NULLIF(SUM(amount),0),2) AS overdue_rate_pct
FROM payments WHERE due_date <= '2026-12-01';

-- 9. Active customers: at least one order within 90 days before 2026-12-01
SELECT COUNT(DISTINCT customer_id) AS active_customers_90d
FROM orders WHERE order_date >= date('2026-12-01','-90 days') AND order_date <= '2026-12-01';

-- 10. Average order value (compute per order before aggregation)
WITH order_totals AS (SELECT o.order_id,SUM(oi.quantity*oi.unit_price) AS order_value
 FROM orders o JOIN order_items oi ON o.order_id=oi.order_id GROUP BY o.order_id)
SELECT COUNT(*) AS total_orders,ROUND(AVG(order_value),2) AS average_order_value_brl FROM order_totals;

-- 11. Sales by state
SELECT c.state,ROUND(SUM(oi.quantity*oi.unit_price),2) AS revenue_brl
FROM customers c JOIN orders o ON c.customer_id=o.customer_id JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY c.state ORDER BY revenue_brl DESC;

-- 12. Invoice/payment reconciliation: installments vs order totals
WITH order_totals AS (SELECT order_id,ROUND(SUM(quantity*unit_price),2) AS order_total FROM order_items GROUP BY order_id),
 payment_totals AS (SELECT order_id,ROUND(SUM(amount),2) AS installments_total FROM payments GROUP BY order_id)
SELECT o.order_id,o.order_total,p.installments_total,ROUND(o.order_total-p.installments_total,2) AS difference_brl
FROM order_totals o JOIN payment_totals p ON o.order_id=p.order_id
WHERE ABS(o.order_total-p.installments_total)>0.009;
