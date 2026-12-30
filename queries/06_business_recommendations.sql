-- Decision-support view: product demand, stock and estimated profit
WITH product_performance AS (
    SELECT p.product_code, p.product_name, p.product_line,
           p.quantity_in_stock,
           COALESCE(SUM(od.quantity_ordered), 0) AS units_sold,
           COALESCE(SUM(od.quantity_ordered * od.price_each), 0) AS revenue,
           COALESCE(SUM(od.quantity_ordered * (od.price_each - p.buy_price)), 0) AS gross_profit
    FROM products p
    LEFT JOIN orderdetails od ON od.product_code = p.product_code
    LEFT JOIN orders o ON o.order_number = od.order_number
                       AND o.status <> 'Cancelled'
    GROUP BY p.product_code, p.product_name, p.product_line, p.quantity_in_stock
)
SELECT product_name, product_line, quantity_in_stock, units_sold,
       ROUND(revenue, 2) AS revenue,
       ROUND(gross_profit, 2) AS estimated_gross_profit,
       CASE
         WHEN quantity_in_stock < 30 AND units_sold >= 20 THEN 'Prioritize replenishment'
         WHEN gross_profit > 500 THEN 'Promote / protect margin'
         WHEN units_sold = 0 THEN 'Review assortment'
         ELSE 'Continue monitoring'
       END AS recommendation
FROM product_performance
ORDER BY
    CASE WHEN quantity_in_stock < 30 AND units_sold >= 20 THEN 1
         WHEN gross_profit > 500 THEN 2
         WHEN units_sold = 0 THEN 3 ELSE 4 END,
    gross_profit DESC;
