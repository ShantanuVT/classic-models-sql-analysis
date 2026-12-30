-- Connect to the classic_models database before running this file.
-- PostgreSQL-compatible schema based on the Classic Models sample database.

DROP TABLE IF EXISTS orderdetails, payments, orders, customers, employees, offices, products, productlines CASCADE;

CREATE TABLE productlines (
    product_line VARCHAR(50) PRIMARY KEY,
    text_description TEXT
);

CREATE TABLE products (
    product_code VARCHAR(15) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_line VARCHAR(50) NOT NULL REFERENCES productlines(product_line),
    product_scale VARCHAR(10),
    product_vendor VARCHAR(100),
    quantity_in_stock INTEGER NOT NULL CHECK (quantity_in_stock >= 0),
    buy_price NUMERIC(10,2) NOT NULL CHECK (buy_price >= 0),
    msrp NUMERIC(10,2) NOT NULL CHECK (msrp >= 0)
);

CREATE TABLE offices (
    office_code VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(50)
);

CREATE TABLE employees (
    employee_number INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    office_code VARCHAR(10) REFERENCES offices(office_code),
    reports_to INTEGER REFERENCES employees(employee_number)
);

CREATE TABLE customers (
    customer_number INTEGER PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    contact_first_name VARCHAR(50),
    contact_last_name VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50),
    sales_rep_employee_number INTEGER REFERENCES employees(employee_number),
    credit_limit NUMERIC(12,2) DEFAULT 0 CHECK (credit_limit >= 0)
);

CREATE TABLE orders (
    order_number INTEGER PRIMARY KEY,
    order_date DATE NOT NULL,
    required_date DATE,
    shipped_date DATE,
    status VARCHAR(20) NOT NULL,
    customer_number INTEGER NOT NULL REFERENCES customers(customer_number)
);

CREATE TABLE orderdetails (
    order_number INTEGER REFERENCES orders(order_number),
    product_code VARCHAR(15) REFERENCES products(product_code),
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    price_each NUMERIC(10,2) NOT NULL CHECK (price_each >= 0),
    order_line_number SMALLINT NOT NULL,
    PRIMARY KEY (order_number, product_code)
);

CREATE TABLE payments (
    customer_number INTEGER REFERENCES customers(customer_number),
    check_number VARCHAR(50),
    payment_date DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
    PRIMARY KEY (customer_number, check_number)
);

CREATE INDEX idx_orders_customer ON orders(customer_number);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orderdetails_product ON orderdetails(product_code);
CREATE INDEX idx_customers_country ON customers(country);
