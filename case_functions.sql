-- SQL CASE Functions | Databricks SQL
-- Run in a fresh schema to avoid table conflicts and duplicate records.

-- Exercise 1: products
CREATE TABLE products (
    product_id STRING,
    product_name STRING,
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
('1', 'Laptop', 1200.00),
('2', 'Phone', 800.00),
('3', 'Keyboard', 45.00),
('4', 'Monitor', 300.00),
('5', 'Mouse', 25.00);

SELECT * FROM products;

-- 1.1 Classification
SELECT product_name, price,
       CASE WHEN price > 1000 THEN 'Expensive' WHEN price BETWEEN 100 AND 1000 THEN 'Mid-range' ELSE 'Budget' END AS price_category
FROM products;

-- Exercise 2: orders
CREATE TABLE orders (
    order_id STRING,
    customer_name STRING,
    amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
('1', 'Alice', 150.00),
('2', 'Bob', 560.00),
('3', 'Charlie', 999.99),
('4', 'Diana', 45.50),
('5', 'Ethan', 1200.00);

SELECT * FROM orders;

-- 2.1 Classification
SELECT customer_name, amount,
       CASE WHEN amount >= 1000 THEN 'High value' WHEN amount BETWEEN 500 AND 999.99 THEN 'Medium value' ELSE 'Low value' END AS order_value_category
FROM orders;

-- Exercise 3: employees
CREATE TABLE employees (
    emp_id STRING,
    emp_name STRING,
    department STRING,
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
('1', 'John', 'IT', 85000),
('2', 'Sara', 'HR', 60000),
('3', 'Mark', 'IT', 75000),
('4', 'Lucy', 'Finance', 95000),
('5', 'Tom', 'HR', 55000);

SELECT * FROM employees;

-- 3.1 Classification
SELECT emp_name, department, salary,
       CASE WHEN department = 'IT' AND salary > 80000 THEN 'Senior IT' WHEN department = 'HR' AND salary > 55000 THEN 'Experienced HR' ELSE 'Staff' END AS position_level
FROM employees;

-- Exercise 4: students
CREATE TABLE students (
    student_id STRING,
    student_name STRING,
    score INT
);

INSERT INTO students VALUES
('1', 'Anna', 92),
('2', 'Ben', 76),
('3', 'Cara', 59),
('4', 'David', 83),
('5', 'Ella', 68);

SELECT * FROM students;

-- 4.1 Classification
SELECT student_name, score,
       CASE WHEN score >= 90 THEN 'A' WHEN score BETWEEN 80 AND 89 THEN 'B' WHEN score BETWEEN 70 AND 79 THEN 'C' WHEN score BETWEEN 60 AND 69 THEN 'D' ELSE 'F' END AS grade
FROM students;

-- Exercise 5: deliveries
CREATE TABLE deliveries (
    delivery_id STRING,
    delivery_time_minutes INT
);

INSERT INTO deliveries VALUES
('1', 45),
('2', 80),
('3', 30),
('4', 65),
('5', 100);

SELECT * FROM deliveries;

-- 5.1 Classification
SELECT delivery_id, delivery_time_minutes,
       CASE WHEN delivery_time_minutes <= 30 THEN 'Fast' WHEN delivery_time_minutes BETWEEN 31 AND 60 THEN 'On Time' ELSE 'Late' END AS performance
FROM deliveries;

-- Exercise 6: tickets
CREATE TABLE tickets (
    ticket_id STRING,
    issue_type STRING,
    priority INT
);

INSERT INTO tickets VALUES
('1', 'Login Issue', 1),
('2', 'Server Down', 3),
('3', 'Slow Down', 2),
('4', 'Email Error', 2),
('5', 'Password Reset', 1);

SELECT * FROM tickets;

-- 6.1 Classification
SELECT issue_type, priority,
       CASE WHEN priority = 3 THEN 'High' WHEN priority = 2 THEN 'Medium' ELSE 'Low' END AS priority_label
FROM tickets;

-- Exercise 7: attendence
CREATE TABLE attendence (
    student_id STRING,
    days_present INT,
    total_days INT
);

INSERT INTO attendence VALUES
('1', 45, 50),
('2', 30, 50),
('3', 48, 50),
('4', 25, 50),
('5', 50, 50);

SELECT * FROM attendence;

-- 7.1 Classification
SELECT student_id, days_present * 100.0 / total_days AS attendence_percentage,
       CASE WHEN days_present * 100.0 / total_days >= 90 THEN 'Excellent' WHEN days_present * 100.0 / total_days >= 75 THEN 'Good' ELSE 'Needs Improvement' END AS attendence_status
FROM attendence;

-- Exercise 8: products_inventory
CREATE TABLE products_inventory (
    product_id STRING,
    stock_qty INT
);

INSERT INTO products_inventory VALUES
('1', 5),
('2', 0),
('3', 25),
('4', 10),
('5', 3);

SELECT * FROM products_inventory;

-- 8.1 Classification
SELECT product_id, stock_qty,
       CASE WHEN stock_qty = 0 THEN 'Out of stock' WHEN stock_qty BETWEEN 1 AND 5 THEN 'Low stock' ELSE 'In stock' END AS stock_status
FROM products_inventory;

-- Exercise 9: classes
CREATE TABLE classes (
    class_id STRING,
    subject STRING,
    enrolled_students INT
);

INSERT INTO classes VALUES
('1', 'Math', 30),
('2', 'English', 25),
('3', 'Science', 15),
('4', 'Art', 5),
('5', 'History', 20);

SELECT * FROM classes;

-- 9.1 Classification
SELECT subject, enrolled_students,
       CASE WHEN enrolled_students >= 25 THEN 'Large' WHEN enrolled_students BETWEEN 10 AND 24 THEN 'Medium' ELSE 'Small' END AS class_size_category
FROM classes;

-- Exercise 10: payments
CREATE TABLE payments (
    payment_id STRING,
    amount DECIMAL(10,2),
    payment_method STRING
);

INSERT INTO payments VALUES
('1', 50.00, 'Card'),
('2', 200.00, 'Cash'),
('3', 150.00, 'Card'),
('4', 75.00, 'Paypal'),
('5', 300.00, 'Cash');

SELECT * FROM payments;

-- 10.1 Classification
SELECT payment_id, payment_method, amount,
       CASE WHEN payment_method = 'Cash' AND amount >= 200.00 THEN 'Eligible for discount' ELSE 'Not eligible' END AS discount_eligibility
FROM payments;
