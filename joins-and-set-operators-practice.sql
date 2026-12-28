-- SQL Server practice: joins, anti-joins, and set operators.
-- Database: SalesDB; schema: Sales.

 /* Question 1 — Customers who have placed orders. */
 SELECT
     C.CustomerID, C.FirstName, C.LastName,
     O.OrderID, O.Sales, O.OrderDate
 FROM Sales.Customers AS C
 INNER JOIN Sales.Orders AS O
     ON O.CustomerID = C.CustomerID;

 /* Question 1B — RIGHT JOIN: return every order, including any order
    without a matching customer record. */
 SELECT
     O.OrderID,
     O.CustomerID,
     C.FirstName,
     C.LastName,
     O.Sales
 FROM Sales.Customers AS C
 RIGHT JOIN Sales.Orders AS O
     ON O.CustomerID = C.CustomerID;

 /* Question 2 — Order details with product information. */
 SELECT
     O.OrderID, O.ProductID, P.Product, P.Category,
     O.Quantity, O.Sales
 FROM Sales.Orders AS O
 INNER JOIN Sales.Products AS P
     ON P.ProductID = O.ProductID;

 /* Question 3 — Accessory sales by customer, above 10,000.
 Includes distinct order count as required by the exercise. */
 SELECT
     C.CustomerID,
     CONCAT(C.FirstName, ' ', C.LastName) AS CustomerName,
     COUNT(DISTINCT O.OrderID) AS TotalOrders,
     SUM(O.Quantity) AS TotalQuantity,
     SUM(O.Sales) AS TotalSales
 FROM Sales.Orders AS O
 INNER JOIN Sales.Customers AS C
     ON C.CustomerID = O.CustomerID
 INNER JOIN Sales.Products AS P
     ON P.ProductID = O.ProductID
 WHERE P.Category = 'Accessories'
 GROUP BY C.CustomerID, C.FirstName, C.LastName
 HAVING SUM(O.Sales) > 10000
 ORDER BY TotalSales DESC;

 /* Question 4 — Customers who have never ordered. */
 SELECT
     C.CustomerID,
     CONCAT(C.FirstName, ' ', C.LastName) AS CustomerName,
     C.Country,
     C.Score
 FROM Sales.Customers AS C
 LEFT JOIN Sales.Orders AS O
     ON O.CustomerID = C.CustomerID
 WHERE O.CustomerID IS NULL;

 /* Question 5 — All customers with order count and sales, including zeroes. */
 SELECT
     C.CustomerID,
     CONCAT(C.FirstName, ' ', C.LastName) AS CustomerName,
     COUNT(O.OrderID) AS TotalOrders,
     COALESCE(SUM(O.Sales), 0) AS TotalSales
 FROM Sales.Customers AS C
 LEFT JOIN Sales.Orders AS O
     ON O.CustomerID = C.CustomerID
 GROUP BY C.CustomerID, C.FirstName, C.LastName
 ORDER BY TotalSales DESC;

 /* Question 6 — Customers with at least one order but no Accessories orders.
 EXISTS checks any order; NOT EXISTS excludes accessory purchases. */
 SELECT
     C.CustomerID,
     CONCAT(C.FirstName, ' ', C.LastName) AS CustomerName,
     C.Country,
     C.Score
 FROM Sales.Customers AS C
 WHERE EXISTS
 (
     SELECT 1
     FROM Sales.Orders AS O
     WHERE O.CustomerID = C.CustomerID
 )
 AND NOT EXISTS
 (
     SELECT 1
     FROM Sales.Orders AS O
     INNER JOIN Sales.Products AS P
         ON P.ProductID = O.ProductID
     WHERE O.CustomerID = C.CustomerID
       AND P.Category = 'Accessories'
 );

 /* UNION — Unique rows from current and archived orders. */
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.Orders
 UNION
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.OrdersArchive
 ORDER BY OrderDate DESC;

 /* EXCEPT — Current orders not found in archive. */
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.Orders
 EXCEPT
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.OrdersArchive
 ORDER BY OrderDate DESC;

 /* INTERSECT — Rows found in both tables. */
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.Orders
 INTERSECT
 SELECT OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.OrdersArchive
 ORDER BY Sales DESC;

 /* LEFT ANTI JOIN — Products never ordered. */
 SELECT P.ProductID, P.Product, P.Category, P.Price
 FROM Sales.Products AS P
 LEFT JOIN Sales.Orders AS O
     ON O.ProductID = P.ProductID
 WHERE O.ProductID IS NULL;

 /* UNION ALL — Preserve all rows and identify their source. */
 SELECT
     'Current' AS Source,
     OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.Orders
 UNION ALL
 SELECT
     'Archive' AS Source,
     OrderID, CustomerID, ProductID, Sales, OrderDate
 FROM Sales.OrdersArchive
 ORDER BY OrderDate DESC;

 /* FULL OUTER JOIN — All employees and all orders, including unmatched rows. */
 SELECT
     E.EmployeeID,
     CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeName,
     O.OrderID,
     O.Sales,
     O.OrderDate
 FROM Sales.Employees AS E
 FULL OUTER JOIN Sales.Orders AS O
     ON E.EmployeeID = O.SalesPersonID;
