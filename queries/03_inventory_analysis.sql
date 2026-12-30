-- 1. Products with low stock (threshold: fewer than 30 units)
SELECT product_code, product_name, quantity_in_stock
FROM products
WHERE quantity_in_stock < 30
ORDER BY quantity_in_stock;

-- 2. Prioritize products with strong demand and low stock
WITH product_sales AS (
    SELECT p.product_code, p.product_name, p.quantity_in_stock,
           COALESCE(SUM(od.quantity_ordered), 0) AS units_sold
    FROM products p
    LEFT JOIN orderdetails od ON od.product_code = p.product_code
    LEFT JOIN orders o ON o.order_number = od.order_number
                       AND o.status <> 'Cancelled'
    GROUP BY p.product_code, p.product_name, p.quantity_in_stock
)
SELECT *,
       CASE
         WHEN quantity_in_stock < 30 AND units_sold >= 20 THEN 'Urgent: reorder'
         WHEN quantity_in_stock < 30 THEN 'Review low stock'
         WHEN units_sold >= 20 THEN 'Monitor demand'
         ELSE 'Normal'
       END AS inventory_action
FROM product_sales
ORDER BY
    CASE WHEN quantity_in_stock < 30 AND units_sold >= 20 THEN 1
         WHEN quantity_in_stock < 30 THEN 2
         WHEN units_sold >= 20 THEN 3 ELSE 4 END,
    units_sold DESC;

-- 3. Estimated gross profit by product (revenue minus purchase cost)
SELECT p.product_code, p.product_name,
       ROUND(SUM(od.quantity_ordered * od.price_each), 2) AS revenue,
       ROUND(SUM(od.quantity_ordered * p.buy_price), 2) AS estimated_cost,
       ROUND(SUM(od.quantity_ordered * (od.price_each - p.buy_price)), 2) AS estimated_gross_profit
FROM products p
JOIN orderdetails od ON od.product_code = p.product_code
JOIN orders o ON o.order_number = od.order_number
WHERE o.status <> 'Cancelled'
GROUP BY p.product_code, p.product_name
ORDER BY estimated_gross_profit DESC;
