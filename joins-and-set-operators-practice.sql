-- 30 Join questions 

/*Retrieve the following information for customers who have placed orders:
- CustomerID
- FirstName
- LastName
- OrderID
- Sales
- OrderDate
Tables: Customers and Orders.*/



Select 
c.CustomerID,
c.FirstName,
c.LastName,
o.OrderID,
o.Sales,
o.OrderDate
from sales.Customers as c
inner join sales.Orders as o 
on c.CustomerID = o.CustomerID 
--Excellent! Your query is correct.



/*Question 2 of 30 — INNER JOIN
Difficulty: Easy

Retrieve the following information for each order:
- OrderID
- ProductID
- Product (product name)
- Category
- Quantity
- Sales
Use the Orders and Products tables.*/


select o.OrderID,
o.ProductID,
p.Product,
p.Category,
o.Quantity,
o.Sales
from sales.orders as  o
inner join sales.Products as p 
on 
o.ProductID = p.ProductID

--Excellent! Your query is 100% correct.


/*Question 3 of 30 — Advanced INNER JOIN
Difficulty: Advanced

Find customers who have placed orders for products in the 'Accessories' category.

Return:
- CustomerID
- CustomerName (combine FirstName and LastName)
- TotalOrders (number of distinct orders)
- TotalQuantity (total quantity purchased)
- TotalSales (sum of sales)
Requirements:
- Use Customers, Orders, and Products.
- Show only customers whose total sales are greater than 10,000.
- Sort by TotalSales in descending order.*/



select 
C.CustomerID,
C.FirstName +' '+ LastName as CustomerName,
sum(o.Quantity) as TotalQuantity,
sum(o.Sales) as totalsales
from sales.orders as o 
inner join sales.Customers as c
on c.CustomerID = o.CustomerID
inner join sales.Products as p
on O.ProductID = P.ProductID
WHERE P.Category = 'Accessories'
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName
having sum(o.Sales) > 10000
order by totalsales desc

--Correct — 10/10
--Excellent! Your query is 100% correct.


/***********************************************************************************/


/*Question 4 of 30 — Advanced LEFT JOIN
Difficulty: Advanced

Find all customers who have never placed an order.

Return:
- CustomerID
- CustomerName (combine FirstName and LastName)
- Country
- Score
Use Customers and Orders. Return only customers with no matching order.*/

select c.CustomerID,
concat(c.FirstName, ' ', c.LastName) as customerName,
c.Country,
c.Score
from sales.Customers as c
left  join sales.Orders as o 
on c.CustomerID = o.CustomerID 
where o.CustomerID is null

/*Correct — 10/10
You're right! Your corrected query is fully correct.*/

--**********************************************************************
/*Question 5 of 30 — Advanced LEFT JOIN
Difficulty: Advanced

Find all customers and their total sales, including customers who have never placed an order.

Return:
- CustomerID
- CustomerName
- TotalOrders
- TotalSales
Requirements:
- Include every customer.
- Customers without orders must show 0 for TotalOrders and TotalSales.
- Sort by TotalSales from highest to lowest.*/


select 
c.CustomerID,
concat(c.FirstName , ' ' , c.LastName) as CustomerName,
count(o.OrderID) as TotalOrders,
COALESCE(sum(o.Sales),0) as TotalSales
from sales.Customers as c
left join sales.Orders as o 
on c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID, 
    c.FirstName, 
    c.LastName
ORDER BY 
    TotalSales DESC;
--Correct — 10/10
--Excellent! Your query is 100% correct.


/*Question 6 — Advanced (ANTI JOIN)
Find all customers who have placed at least one order, but have never purchased a product from the Accessories category.

Display:
- CustomerID
- CustomerName
- Country
- Score
Use the relevant tables and avoid duplicate customers.

Write your SQL query. No hints!*/

select c.CustomerID, 
concat(c.FirstName, ' ', c.LastName) as CustomerName,
c.Country,
c.Score
from sales.Customers as c
left join sales.orders as o
on c.CustomerID = o.CustomerID
where o.CustomerID is null


/*Next Random Question — UNION
Difficulty: Advanced

You have two tables: Orders and OrdersArchive.

Write a query to combine records from both tables and display:
- OrderID
- CustomerID
- ProductID
- Sales
- OrderDate
Requirements:
1. Return unique rows only.
2. Include records from both tables.
3. Sort the final result by OrderDate descending.*/


select o.OrderID,
o.CustomerID,
o.ProductID,
o.Sales,
o.OrderDate
from sales.Orders as o 
union
select 
A.OrderID,
A.CustomerID,
A.ProductID,
A.Sales,
A.OrderDate
from sales.OrdersArchive as A
ORDER BY OrderDate DESC;

/*Next Random Question — EXCEPT
Difficulty: Advanced

Find orders that exist in Orders but do not exist in OrdersArchive.

Display:
- OrderID
- CustomerID
- ProductID
- Sales
- OrderDate
Use the EXCEPT operator.

Write your query!*/



select

o.OrderID,
o.CustomerID,
o.ProductID,
o.Sales,
o.OrderDate
from sales.Orders as o 

Except

select 
A.OrderID,
A.CustomerID,
A.ProductID,
A.Sales,
A.OrderDate
from sales.OrdersArchive as A
ORDER BY OrderDate DESC;



/*Next Random Question — INTERSECT
Difficulty: Advanced

Find orders that exist in both Orders and OrdersArchive.

Display:
- OrderID
- CustomerID
- ProductID
- Sales
- OrderDate
Requirements:
- Use INTERSECT.
- Return only matching rows.
- Sort by Sales in descending order.*/


select
o.OrderID,
o.CustomerID,
o.ProductID,
o.Sales,
o.OrderDate
from sales.Orders as o 

intersect

select 
A.OrderID,
A.CustomerID,
A.ProductID,
A.Sales,
A.OrderDate
from sales.OrdersArchive as A
ORDER BY Sales  DESC;


/*Next Random Question — LEFT ANTI JOIN
Difficulty: Advanced

Find all products that have never been ordered.

Display:
- ProductID
- Product
- Category
- Price
Requirements:
- Use LEFT JOIN.
- Return only products without matching records in Orders.
- Do not use NOT EXISTS.*/

select 
p.ProductID,
p.Product,
p.Category,
p.Price
from sales.Products as p
left join sales.Orders as o
on 
p.ProductID = o.ProductID
where o.ProductID is null

/*Next Random Question — UNION ALL
Difficulty: Advanced

Combine all records from Orders and OrdersArchive.

Display:
- OrderID
- CustomerID
- ProductID
- Sales
- OrderDate
Requirements:
1. Include duplicate records.
2. Include records from both tables.
3. Add a column named Source to identify whether each record comes from 'Current' or 'Archive'.
4. Sort by OrderDate descending.*/

select
'Orders' as sourcetable,
o.OrderID,
o.CustomerID,
o.ProductID,
o.Sales,
o.OrderDate
from sales.Orders as o 

Union All

select 
'Archive' as sourcetable,
A.OrderID,
A.CustomerID,
A.ProductID,
A.Sales,
A.OrderDate
from sales.OrdersArchive as A
ORDER BY OrderDate  DESC;

/*Next Random Question — FULL OUTER JOIN
Difficulty: Advanced

Find all employees and all orders, including employees who haven't handled any orders and orders that have no matching employee.

Display:
- EmployeeID
- EmployeeName
- OrderID
- Sales
- OrderDate
Use Employees and Orders.*/

select e.EmployeeID,
concat(E.FirstName, ' ', E.LastName) as EmployeeName,
O.OrderID,
O.Sales,
O.OrderDate
from sales.Employees as E
full join sales.orders as o
on E.EmployeeID = o.SalesPersonID
