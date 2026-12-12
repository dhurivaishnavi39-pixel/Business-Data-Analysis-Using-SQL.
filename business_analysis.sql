
-- =====================================================
-- PROJECT: BUSINESS DATA ANALYSIS USING SQL
-- MODULE 03 - WEEK 3
-- =====================================================

-- 1. CREATE DATABASE

CREATE DATABASE business_analysis;

USE business_analysis;


-- 2. CREATE CUSTOMERS TABLE

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);


-- 3. CREATE PRODUCTS TABLE

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);


-- 4. CREATE ORDERS TABLE

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


-- 5. INSERT SAMPLE CUSTOMER DATA

INSERT INTO Customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'India'),
(2, 'Priya Patil', 'Pune', 'India'),
(3, 'Rahul Verma', 'Delhi', 'India'),
(4, 'Sneha Joshi', 'Nashik', 'India'),
(5, 'Rohan Mehta', 'Mumbai', 'India'),
(6, 'Ananya Desai', 'Pune', 'India');


-- 6. INSERT SAMPLE PRODUCT DATA

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile Phone', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Office Chair', 'Furniture', 7500),
(105, 'Keyboard', 'Accessories', 1500),
(106, 'Desk', 'Furniture', 12000);


-- 7. INSERT SAMPLE ORDER DATA

INSERT INTO Orders VALUES
(1001, 1, 101, '2026-01-05', 1),
(1002, 2, 102, '2026-01-08', 2),
(1003, 3, 103, '2026-01-10', 3),
(1004, 1, 104, '2026-01-15', 1),
(1005, 4, 105, '2026-02-02', 2),
(1006, 5, 101, '2026-02-05', 1),
(1007, 6, 106, '2026-02-10', 1),
(1008, 2, 103, '2026-02-15', 2),
(1009, 3, 102, '2026-03-01', 1),
(1010, 5, 105, '2026-03-05', 4);


-- 8. VIEW ALL TABLE RECORDS

SELECT * FROM Customers;

SELECT * FROM Products;

SELECT * FROM Orders;


-- 9. SELECT AND WHERE QUERIES

-- Display all products costing more than 5000

SELECT *
FROM Products
WHERE price > 5000;


-- Display customers from Mumbai

SELECT *
FROM Customers
WHERE city = 'Mumbai';


-- 10. ORDER BY QUERIES

-- Sort products by price from highest to lowest

SELECT *
FROM Products
ORDER BY price DESC;


-- Sort orders by date

SELECT *
FROM Orders
ORDER BY order_date ASC;


-- 11. AGGREGATE FUNCTIONS

-- Total number of orders

SELECT COUNT(*) AS total_orders
FROM Orders;


-- Total quantity of products sold

SELECT SUM(quantity) AS total_quantity_sold
FROM Orders;


-- Average product price

SELECT AVG(price) AS average_product_price
FROM Products;


-- Highest product price

SELECT MAX(price) AS highest_product_price
FROM Products;


-- Lowest product price

SELECT MIN(price) AS lowest_product_price
FROM Products;


-- 12. GROUP BY ANALYSIS

-- Number of products in each category

SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;


-- Total quantity sold for each product

SELECT product_id, SUM(quantity) AS total_quantity
FROM Orders
GROUP BY product_id;


-- Number of orders placed by each customer

SELECT customer_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY customer_id;


-- 13. SALES ANALYSIS USING JOIN

SELECT
    Orders.order_id,
    Customers.customer_name,
    Products.product_name,
    Products.category,
    Orders.quantity,
    Products.price,
    Orders.quantity * Products.price AS total_sales,
    Orders.order_date
FROM Orders
INNER JOIN Customers
ON Orders.customer_id = Customers.customer_id
INNER JOIN Products
ON Orders.product_id = Products.product_id;


-- 14. TOTAL SALES BY PRODUCT

SELECT
    Products.product_name,
    SUM(Orders.quantity * Products.price) AS total_sales
FROM Orders
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Products.product_name
ORDER BY total_sales DESC;


-- 15. TOTAL SALES BY CUSTOMER

SELECT
    Customers.customer_name,
    SUM(Orders.quantity * Products.price) AS customer_sales
FROM Orders
INNER JOIN Customers
ON Orders.customer_id = Customers.customer_id
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Customers.customer_name
ORDER BY customer_sales DESC;


-- 16. TOTAL SALES BY CATEGORY

SELECT
    Products.category,
    SUM(Orders.quantity * Products.price) AS category_sales
FROM Orders
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Products.category
ORDER BY category_sales DESC;


-- 17. MONTHLY SALES ANALYSIS

SELECT
    MONTH(order_date) AS sales_month,
    SUM(Orders.quantity * Products.price) AS monthly_sales
FROM Orders
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY MONTH(order_date)
ORDER BY sales_month;


-- 18. BUSINESS INSIGHTS

-- Customer with the highest total sales

SELECT
    Customers.customer_name,
    SUM(Orders.quantity * Products.price) AS total_sales
FROM Orders
INNER JOIN Customers
ON Orders.customer_id = Customers.customer_id
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Customers.customer_name
ORDER BY total_sales DESC
LIMIT 1;


-- Best-selling product by quantity

SELECT
    Products.product_name,
    SUM(Orders.quantity) AS units_sold
FROM Orders
INNER JOIN Products
ON Orders.product_id = Products.product_id
GROUP BY Products.product_name
ORDER BY units_sold DESC
LIMIT 1;


-- =====================================================
-- END OF BUSINESS DATA ANALYSIS PROJECT
-- =====================================================
