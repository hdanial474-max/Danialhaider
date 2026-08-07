-- ==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 05 - Time Series Analysis
Author  : Mohammad Danial Haider
Purpose : Analyze business performance over time.
Database: SuperstoreDB
-- ==========================================================

-- What period does our dataset cover?

SELECT
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date
FROM Orders;

-- How many orders were placed each year?

SELECT
    YEAR(Order_Date) AS Order_Year,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

-- Profit by Year

SELECT
    YEAR(Order_Date) AS Order_Year,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

-- Sales by Quarter

SELECT
    YEAR(Order_Date) AS Order_Year,
    DATEPART(QUARTER, Order_Date) AS Quarter,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    YEAR(Order_Date),
    DATEPART(QUARTER, Order_Date)
ORDER BY
    Order_Year,
    Quarter;

-- Sales by Month

SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY
    Order_Year,
    Month_Number;

-- Profit by Year

SELECT
    YEAR(Order_Date) AS Order_Year,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

-- Sales by Quarter

SELECT
    YEAR(Order_Date) AS Order_Year,
    DATEPART(QUARTER, Order_Date) AS Quarter,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    YEAR(Order_Date),
    DATEPART(QUARTER, Order_Date)
ORDER BY
    Order_Year,
    Quarter;

-- Sales by Month

SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY
    Order_Year,
    Month_Number;

-- Best Sales Month

SELECT TOP 1
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY Total_Sales DESC;

-- Best Profit Month

SELECT TOP 1
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY Total_Profit DESC;

-- Worst Profit Month

SELECT TOP 1
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY Total_Profit ASC;

-- Average Monthly Sales

SELECT
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    AVG(Sales) AS Average_Monthly_Sales
FROM Orders
GROUP BY
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY Month_Number;

-- Average Monthly Profit

SELECT
    MONTH(Order_Date) AS Month_Number,
    DATENAME(MONTH, Order_Date) AS Month_Name,
    AVG(Profit) AS Average_Monthly_Profit
FROM Orders
GROUP BY
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY Month_Number;
