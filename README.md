# SQL Joins, Anti-Joins, and Set Operators

A collection of SQL Server practice queries using the `SalesDB` database. The exercises explore how to combine, compare, and filter relational data across customers, orders, employees, and products.

## Topics Covered

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN

### Anti-Join Patterns
- LEFT JOIN with NULL filtering
- NOT EXISTS
- NOT IN

### Set Operators
- UNION
- UNION ALL
- EXCEPT
- INTERSECT

## Database Tables

The queries reference these tables in the `Sales` schema:

- Customers
- Employees
- Orders
- OrdersArchive
- Products

## Business-Style Exercises

- Retrieve order details with customer and product information.
- Find customers who have not placed orders.
- Calculate customer order counts and sales totals.
- Identify products that have never been ordered.
- Compare current orders with archived orders.
- Find common records and records that exist in only one dataset.

## Files

- [joins-and-set-operators-practice.sql](./joins-and-set-operators-practice.sql) — practice questions and query examples.

## Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- A `SalesDB` database with the tables and columns referenced in the script.

**Author:** Sajid Karim
