# Database schema

The project uses eight related tables.

| Table | Purpose | Primary key |
|---|---|---|
| productlines | Product categories | product_line |
| products | Product catalogue, stock and prices | product_code |
| offices | Office locations | office_code |
| employees | Employees and reporting structure | employee_number |
| customers | Customer and sales representative details | customer_number |
| orders | Customer orders and shipment status | order_number |
| orderdetails | Products and quantities within each order | order_number + product_code |
| payments | Customer payment transactions | customer_number + check_number |

## Main relationships

- `products.product_line` → `productlines.product_line`
- `employees.office_code` → `offices.office_code`
- `employees.reports_to` → `employees.employee_number`
- `customers.sales_rep_employee_number` → `employees.employee_number`
- `orders.customer_number` → `customers.customer_number`
- `orderdetails.order_number` → `orders.order_number`
- `orderdetails.product_code` → `products.product_code`
- `payments.customer_number` → `customers.customer_number`

The `orderdetails` table is the bridge between orders and products. Revenue is calculated as `quantity_ordered * price_each`.
