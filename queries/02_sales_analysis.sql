-- 1. Revenue by product (quantity x selling price)
SELECT p.product_code, p.product_name,
       SUM(od.quantity_ordered) AS units_sold,
       ROUND(SUM(od.quantity_ordered * od.price_each), 2) AS sales_revenue
FROM orderdetails od
JOIN products p ON p.product_code = od.product_code
JOIN orders o ON o.order_number = od.order_number
WHERE o.status <> 'Cancelled'
GROUP BY p.product_code, p.product_name
ORDER BY sales_revenue DESC;

-- 2. Monthly revenue
SELECT DATE_TRUNC('month', o.order_date)::date AS sales_month,
       ROUND(SUM(od.quantity_ordered * od.price_each), 2) AS revenue
FROM orders o
JOIN orderdetails od ON od.order_number = o.order_number
WHERE o.status <> 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;

-- 3. Revenue by product line
SELECT p.product_line,
       ROUND(SUM(od.quantity_ordered * od.price_each), 2) AS revenue
FROM orderdetails od
JOIN products p ON p.product_code = od.product_code
JOIN orders o ON o.order_number = od.order_number
WHERE o.status <> 'Cancelled'
GROUP BY p.product_line
ORDER BY revenue DESC;

-- 4. Top 5 customers by order value
SELECT c.customer_name,
       ROUND(SUM(od.quantity_ordered * od.price_each), 2) AS total_order_value
FROM customers c
JOIN orders o ON o.customer_number = c.customer_number
JOIN orderdetails od ON od.order_number = o.order_number
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_number, c.customer_name
ORDER BY total_order_value DESC
LIMIT 5;

-- 5. Average order value
WITH order_totals AS (
    SELECT o.order_number,
           SUM(od.quantity_ordered * od.price_each) AS order_value
    FROM orders o
    JOIN orderdetails od ON od.order_number = o.order_number
    WHERE o.status <> 'Cancelled'
    GROUP BY o.order_number
)
SELECT ROUND(AVG(order_value), 2) AS average_order_value
FROM order_totals;
