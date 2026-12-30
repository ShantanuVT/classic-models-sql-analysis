-- 1. Customer lifetime value proxy (historical sales value)
-- This is observed order revenue, not a forecast of future customer value.
WITH customer_value AS (
    SELECT c.customer_number, c.customer_name,
           COALESCE(SUM(od.quantity_ordered * od.price_each), 0) AS lifetime_revenue,
           COUNT(DISTINCT o.order_number) AS order_count
    FROM customers c
    LEFT JOIN orders o ON o.customer_number = c.customer_number
                      AND o.status <> 'Cancelled'
    LEFT JOIN orderdetails od ON od.order_number = o.order_number
    GROUP BY c.customer_number, c.customer_name
)
SELECT customer_name, order_count,
       ROUND(lifetime_revenue, 2) AS historical_customer_revenue,
       ROUND(lifetime_revenue / NULLIF(order_count, 0), 2) AS average_order_value
FROM customer_value
ORDER BY lifetime_revenue DESC;

-- 2. Overall KPIs
WITH order_values AS (
    SELECT o.order_number,
           SUM(od.quantity_ordered * od.price_each) AS order_value
    FROM orders o
    JOIN orderdetails od ON od.order_number = o.order_number
    WHERE o.status <> 'Cancelled'
    GROUP BY o.order_number
)
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM orders WHERE status <> 'Cancelled') AS non_cancelled_orders,
    (SELECT ROUND(SUM(order_value), 2) FROM order_values) AS total_revenue,
    (SELECT ROUND(AVG(order_value), 2) FROM order_values) AS average_order_value;

-- 3. Estimated gross margin percentage
SELECT ROUND(
    100.0 * SUM(od.quantity_ordered * (od.price_each - p.buy_price))
    / NULLIF(SUM(od.quantity_ordered * od.price_each), 0), 2
) AS estimated_gross_margin_percent
FROM orderdetails od
JOIN products p ON p.product_code = od.product_code
JOIN orders o ON o.order_number = od.order_number
WHERE o.status <> 'Cancelled';

-- 4. Illustrative customer acquisition cost ceiling
-- Assumption: spend no more than 20% of historical gross profit to acquire a similar customer.
-- This is a planning assumption, NOT an observed marketing cost.
WITH customer_profit AS (
    SELECT c.customer_number, c.customer_name,
           SUM(od.quantity_ordered * (od.price_each - p.buy_price)) AS gross_profit
    FROM customers c
    JOIN orders o ON o.customer_number = c.customer_number
    JOIN orderdetails od ON od.order_number = o.order_number
    JOIN products p ON p.product_code = od.product_code
    WHERE o.status <> 'Cancelled'
    GROUP BY c.customer_number, c.customer_name
)
SELECT customer_name, ROUND(gross_profit, 2) AS historical_gross_profit,
       ROUND(gross_profit * 0.20, 2) AS illustrative_max_acquisition_spend
FROM customer_profit
ORDER BY illustrative_max_acquisition_spend DESC;
