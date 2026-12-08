USE northwind;

-- (Template made by AI)
-- ==========================================
-- WORKBOOK 7 - NESTED QUERIES
-- Author: Walen Calderon
-- ==========================================


-- 01. What is the product name(s) of the
-- most expensive products?
-- HINT: Find the maximum price in a subquery
-- and use it to find the matching products.


SELECT ProductName 
FROM products 
WHERE UnitPrice = (
	SELECT 
		MAX(UnitPrice) 
        FROM products
);



-- 02. What is the order ID, shipping name,
-- and shipping address of all orders shipped
-- via "Federal Shipping"?
-- HINT: Find the shipper ID in a subquery.

SELECT OrderID, ShipName, ShipAddress FROM orders WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName = 'Federal Shipping');  



-- 03. What are the order IDs of the orders
-- that ordered "Sasquatch Ale"?
-- HINT: Find the product ID in a subquery
-- and use it to find the matching orders
-- from the order details table.

SELECT OrderID, ShipName, ShipAddress FROM orders WHERE ShipVia = (SELECT ShipperID FROM shippers WHERE CompanyName = 'Federal Shipping');

-- 04. What is the name of the employee
-- that sold order 10266?
SELECT  FirstName, LastName FROM employees WHERE EmployeeID = (SELECT EmployeeID FROM orders WHERE OrderID = 10266);


-- 05. What is the name of the customer
-- that bought order 10266?
SELECT  ContactName FROM customers WHERE CustomerID = (SELECT CustomerID FROM orders WHERE OrderID = 10266);

