==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 01 - Business Overview
Author  : Mohammad Danial Haider
Purpose : Generate executive KPIs for business performance.
Database: SuperstoreDB
==========================================================

-- What is the overall performance of the business?

SELECT
    SUM(Sales) AS [Total Sales],
    COUNT(DISTINCT Order_ID) AS [Total Orders],
    COUNT(DISTINCT Customer_ID) AS [Total Customers],
    SUM(Profit) AS [Total Profit]
FROM Orders;

-- On average, how much does a customer spend per order?

SELECT
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS [Average Order Value]
FROM Orders;

-- How much profit does each order generate on average?

SELECT
    SUM(Profit) / COUNT(DISTINCT Order_ID) AS [Average Profit per Order]
FROM Orders;

-- What percentage of sales is retained as profit?

SELECT
    (SUM(Profit) / SUM(Sales)) * 100 AS [Profit Margin %]
FROM Orders;

-- What is the scope of our dataset?

SELECT
    COUNT(DISTINCT Product_ID) AS [Total Products],
    COUNT(DISTINCT Category) AS [Total Categories],
    COUNT(DISTINCT Sub_Category) AS [Total Sub-Categories]
FROM Orders;

-- What time period does this dataset cover?

SELECT
    MIN(Order_Date) AS [First Order Date],
    MAX(Order_Date) AS [Last Order Date]
FROM Orders;

-- Executive KPI Summary (One Query)

SELECT
    SUM(Sales) AS [Total Sales],
    COUNT(DISTINCT Order_ID) AS [Total Orders],
    COUNT(DISTINCT Customer_ID) AS [Total Customers],
    SUM(Profit) AS [Total Profit],
    SUM(Sales) / COUNT(DISTINCT Order_ID) AS [Average Order Value],
    SUM(Profit) / COUNT(DISTINCT Order_ID) AS [Average Profit per Order],
    (SUM(Profit) / SUM(Sales)) * 100 AS [Profit Margin %]
FROM Orders;