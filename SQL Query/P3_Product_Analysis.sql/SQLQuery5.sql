==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 03 - Product Analysis
Author  : Mohammad Danial Haider
Purpose : Analyze product performance, sales,
          profitability, and discounts.
Database: SuperstoreDB
==========================================================

-- How many unique products does the company sell?

SELECT
    COUNT(DISTINCT Product_ID) AS Total_Products
FROM Orders;

-- How many products belong to each category?

SELECT
    Category,
    COUNT(DISTINCT Product_ID) AS Total_Products
FROM Orders
GROUP BY Category
ORDER BY Total_Products DESC;

-- Which sub-categories contain the most products?

SELECT
    Sub_Category,
    COUNT(DISTINCT Product_ID) AS Total_Products
FROM Orders
GROUP BY Sub_Category
ORDER BY Total_Products DESC;

-- Which category generates the highest sales?

SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Which sub-category generates the most revenue?

SELECT
    Sub_Category,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

-- Which products generate the highest revenue?

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
ORDER BY Total_Sales DESC;

-- Which products have the lowest sales?

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
ORDER BY Total_Sales ASC;

-- Which category generates the most profit?

SELECT
    Category,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Which sub-categories are the most profitable?

SELECT
    Sub_Category,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;

-- Which individual products generate the highest profit?

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
ORDER BY Total_Profit DESC;

-- Which products are losing the most money?

SELECT TOP 10
    Product_ID,
    Product_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
ORDER BY Total_Profit ASC;

-- Which category receives the highest average discount?

SELECT
    Category,
    AVG(Discount) AS Avg_Discount
FROM Orders
GROUP BY Category
ORDER BY Avg_Discount DESC;

-- Average Discount by Sub-Category

SELECT
    Sub_Category,
    AVG(Discount) AS Avg_Discount
FROM Orders
GROUP BY Sub_Category
ORDER BY Avg_Discount DESC;

-- Products with Highest Average Discount
SELECT TOP 10
    Product_ID,
    Product_Name,
    AVG(Discount) AS Avg_Discount
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
ORDER BY Avg_Discount DESC;

-- Which products sell well but generate little or no profit?

SELECT
    Product_ID,
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    Product_ID,
    Product_Name
HAVING
    SUM(Sales) > 5000
    AND SUM(Profit) < 500
ORDER BY Total_Sales DESC;

-- Which category is the most profitable relative to its sales?

SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM Orders
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;
