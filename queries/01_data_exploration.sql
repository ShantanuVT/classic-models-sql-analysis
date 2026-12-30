-- 1. Check row counts for every table
SELECT 'productlines' AS table_name, COUNT(*) AS row_count FROM productlines
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'offices', COUNT(*) FROM offices
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'orderdetails', COUNT(*) FROM orderdetails
UNION ALL SELECT 'payments', COUNT(*) FROM payments
ORDER BY table_name;

-- 2. Inspect products
SELECT * FROM products ORDER BY product_name;

-- 3. Orders by status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 4. Customers by country
SELECT country, COUNT(*) AS customer_count
FROM customers
GROUP BY country
ORDER BY customer_count DESC;

-- 5. Check orders without a shipment date
SELECT order_number, status, order_date
FROM orders
WHERE shipped_date IS NULL;
