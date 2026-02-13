CREATE DATABASE IF NOT EXISTS sales_db;
USE sales_db;

CREATE TABLE sales (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    customer_name VARCHAR(100),
    region VARCHAR(50),
    sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    quantity INT
);
SELECT * FROM sales;
DROP TABLE sales;
CREATE TABLE sales (
    order_date DATE,
    order_id VARCHAR(20),
    product VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    region VARCHAR(50),
    city VARCHAR(50),
    payment_method VARCHAR(50),
    customer_age INT,
    customer_type VARCHAR(50)
);
SELECT * FROM sales;
SELECT COUNT(*) FROM sales;
#View Data
SELECT * FROM sales LIMIT 10;
#Table Records
SELECT COUNT(*) AS total_records
FROM sales;
#Create Calculated Column (Total Sales)
SELECT order_id,
       product,
       quantity,
       unit_price,
       (quantity * unit_price) AS total_sales
FROM sales;

#Filter (WHERE)
SELECT *
FROM sales
WHERE category = 'Electronics';

#Filter by Region
SELECT *
FROM sales
WHERE region = 'North';

#Sorting(oder by)
SELECT order_id,
       product,
       (quantity * unit_price) AS total_sales
FROM sales
ORDER BY total_sales DESC
LIMIT 5;

#Total Revenue by Category(group by)
SELECT category,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY category;

#Total Revenue by Region
SELECT region,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY region;

#Average Customer Age by Customer Type
SELECT customer_type,
       AVG(customer_age) AS avg_age
FROM sales
GROUP BY customer_type;

#Having(filter aggregate result
SELECT region,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(quantity * unit_price) > 100000;

#Pattern search(LIKE)
SELECT *
FROM sales
WHERE city LIKE 'B%';

#Date Range(BETWEEN)
SELECT *
FROM sales
WHERE city LIKE 'B%';

#Top 5 product by revenue
SELECT product,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 5;

#Top 5 cities by revenue
SELECT city,
       SUM(quantity * unit_price) AS total_revenue
FROM sales
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 5;













