-- answers.sql
-- Assignment: Joins and Relationships

/* 
Question 1 🧑‍💼
Get the firstName, lastName, email, and officeCode of all employees
using an INNER JOIN with the offices table.
*/
SELECT e.firstName, e.lastName, e.email, o.officeCode
FROM employees AS e
INNER JOIN offices AS o
    ON e.officeCode = o.officeCode;


--------------------------------------------------------------

/*
Question 2 🛍️
Get the productName, productVendor, and productLine 
using a LEFT JOIN between products and productlines.
*/
SELECT p.productName, p.productVendor, pl.productLine
FROM products AS p
LEFT JOIN productlines AS pl
    ON p.productLine = pl.productLine;


--------------------------------------------------------------

/*
Question 3 📦
Retrieve the orderDate, shippedDate, status, and customerNumber
for the first 10 orders using a RIGHT JOIN between customers and orders.
*/
SELECT o.orderDate, o.shippedDate, o.status, o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
