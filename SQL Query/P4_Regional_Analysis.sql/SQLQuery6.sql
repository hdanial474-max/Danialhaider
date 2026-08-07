-- ==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 04 - Regional Analysis
Author  : Mohammad Danial Haider
Purpose : Analyze sales and profitability by region,
          state, and city.
Database: SuperstoreDB
-- ==========================================================

-- How many sales regions does the company operate in?

SELECT
    COUNT(DISTINCT Region) AS Total_Regions
FROM Orders;

-- Total States

SELECT
    COUNT(DISTINCT State) AS Total_States
FROM Orders;

-- Total Cities

SELECT
    COUNT(DISTINCT City) AS Total_Cities
FROM Orders;
Query 4 – Orders by Region
Business Question
Which region processes the most customer orders?

SELECT
    Region,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Orders
GROUP BY Region
ORDER BY Total_Orders DESC;

-- Which region generates the highest revenue?

SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Sales by State

SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY State
ORDER BY Total_Sales DESC;

-- Top 10 States by Sales

SELECT TOP 10
    State,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY State
ORDER BY Total_Sales DESC;

-- Bottom 10 States by Sales

SELECT TOP 10
    State,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY State
ORDER BY Total_Sales ASC;

-- Sales by City

SELECT
    City,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY City
ORDER BY Total_Sales DESC;

-- Top 10 Cities by Sales

SELECT TOP 10
    City,
    State,
    SUM(Sales) AS Total_Sales
FROM Orders
GROUP BY
    City,
    State
ORDER BY Total_Sales DESC;

-- Which region is the most profitable?

SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Profit by State

SELECT
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY State
ORDER BY Total_Profit DESC;

-- Top 10 States by Profit

SELECT TOP 10
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY State
ORDER BY Total_Profit DESC;

-- Bottom 10 States by Profit

SELECT TOP 10
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY State
ORDER BY Total_Profit ASC;

-- Profit by City

SELECT
    City,
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    City,
    State
ORDER BY Total_Profit DESC;

-- Which region converts sales into profit most efficiently?

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM Orders
GROUP BY Region
ORDER BY Profit_Margin_Percentage DESC;

-- State Profit Margin

SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM Orders
GROUP BY State
ORDER BY Profit_Margin_Percentage DESC;

-- Bottom 10 States by Profit

SELECT TOP 10
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY State
ORDER BY Total_Profit ASC;

-- Profit by City

SELECT
    City,
    State,
    SUM(Profit) AS Total_Profit
FROM Orders
GROUP BY
    City,
    State
ORDER BY Total_Profit DESC;

-- Which region converts sales into profit most efficiently?

SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM Orders
GROUP BY Region
ORDER BY Profit_Margin_Percentage DESC;

-- State Profit Margin

SELECT
    State,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Percentage
FROM Orders
GROUP BY State
ORDER BY Profit_Margin_Percentage DESC;
