-- 1. Segment customers by total order value
WITH customer_spend AS (
    SELECT c.customer_number, c.customer_name, c.country,
           COALESCE(SUM(od.quantity_ordered * od.price_each), 0) AS lifetime_sales
    FROM customers c
    LEFT JOIN orders o ON o.customer_number = c.customer_number
                      AND o.status <> 'Cancelled'
    LEFT JOIN orderdetails od ON od.order_number = o.order_number
    GROUP BY c.customer_number, c.customer_name, c.country
)
SELECT customer_name, country, ROUND(lifetime_sales, 2) AS lifetime_sales,
       CASE
         WHEN lifetime_sales >= 4000 THEN 'High Value'
         WHEN lifetime_sales >= 2000 THEN 'Medium Value'
         WHEN lifetime_sales > 0 THEN 'Low Value'
         ELSE 'No Orders'
       END AS customer_segment
FROM customer_spend
ORDER BY lifetime_sales DESC;

-- 2. Sales by country
SELECT c.country,
       COUNT(DISTINCT c.customer_number) AS customers,
       COUNT(DISTINCT o.order_number) AS orders,
       ROUND(COALESCE(SUM(od.quantity_ordered * od.price_each), 0), 2) AS revenue
FROM customers c
LEFT JOIN orders o ON o.customer_number = c.customer_number
                  AND o.status <> 'Cancelled'
LEFT JOIN orderdetails od ON od.order_number = o.order_number
GROUP BY c.country
ORDER BY revenue DESC;

-- 3. Customers who have never placed an order (NOT EXISTS subquery)
SELECT c.customer_number, c.customer_name, c.country
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_number = c.customer_number
);

-- 4. Repeat-purchase customers
SELECT c.customer_name, COUNT(o.order_number) AS number_of_orders
FROM customers c
JOIN orders o ON o.customer_number = c.customer_number
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_number, c.customer_name
HAVING COUNT(o.order_number) > 1
ORDER BY number_of_orders DESC;
