-- ==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 02 - Customer Analysis
Author  : Mohammad Danial Haider
Purpose : Analyze customer behavior, profitability, and
          purchasing patterns.
Database: SuperstoreDB
-- ==========================================================

-- How many unique customers does the company have?

SELECT
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM Orders;

-- Which customer segment has the most customers?

SELECT
    Segment,
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM Orders
GROUP BY Segment
ORDER BY Total_Customers DESC;

-- What percentage of customers belong to each segment?

SELECT
    Segment,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(
        COUNT(DISTINCT Customer_ID) * 100.0 /
        (SELECT COUNT(DISTINCT Customer_ID) FROM Orders),
        2
    ) AS Customer_Percentage
FROM Orders
GROUP BY Segment
ORDER BY Customer_Percentage DESC;

-- On average, how much revenue does each customer generate?

SELECT
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Customer_ID),
        2
    ) AS Avg_Sales_Per_Customer
FROM Orders;

-- On average, how much profit does each customer generate?

SELECT
    ROUND(
        SUM(Profit) / COUNT(DISTINCT Customer_ID),
        2
    ) AS Avg_Profit_Per_Customer
FROM Orders;

-- How much has each customer contributed over the entire dataset?

SELECT
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Lifetime_Sales,
    SUM(Profit) AS Lifetime_Profit
FROM Orders
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY Lifetime_Sales DESC;

-- Who are our highest-revenue customers?

SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY Total_Sales DESC;

-- Which customers generate the most profit?

SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY Total_Profit DESC;

-- Which customers are costing the business money?

SELECT TOP 10
    Customer_ID,
    Customer_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    Customer_ID,
    Customer_Name
ORDER BY Total_Profit ASC;