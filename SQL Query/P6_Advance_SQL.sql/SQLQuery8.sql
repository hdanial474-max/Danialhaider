-- ==========================================================
Project : Superstore Data Analytics Portfolio
Module  : 06 - Advanced SQL Analytics
Author  : Mohammad Danial Haider
Purpose : Advanced analytical SQL using CTEs and
          Window Functions.
Database: SuperstoreDB
-- ==========================================================


-- Who are our top customers by total sales?

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT TOP 10 *
FROM CustomerSales
ORDER BY Total_Sales DESC;

WITH CategorySales AS
(
    SELECT
        Category,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit
    FROM Orders
    GROUP BY Category
)
SELECT *
FROM CategorySales
ORDER BY Total_Sales DESC;

-- List customers by sales with a unique ranking.

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    ROW_NUMBER() OVER (ORDER BY Total_Sales DESC) AS Row_Num,
    Customer_ID,
    Customer_Name,
    Total_Sales
FROM CustomerSales;

-- RANK

WITH CustomerProfit AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Profit) AS Total_Profit
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    RANK() OVER (ORDER BY Total_Profit DESC) AS Profit_Rank,
    Customer_ID,
    Customer_Name,
    Total_Profit
FROM CustomerProfit;

-- DENSE RANK

WITH CustomerProfit AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Profit) AS Total_Profit
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    DENSE_RANK() OVER (ORDER BY Total_Profit DESC) AS Dense_Rank,
    Customer_ID,
    Customer_Name,
    Total_Profit
FROM CustomerProfit;

-- Divide customers into four groups based on total sales.

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    Customer_ID,
    Customer_Name,
    Total_Sales,
    NTILE(4) OVER (ORDER BY Total_Sales DESC) AS Customer_Quartile
FROM CustomerSales;

------------------------------- PHASE 6 - PART 2 --------------------------

-- How has cumulative sales grown over time?
-- Create Monthly Sales

WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Sales
    FROM Orders
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Monthly_Sales,
    SUM(Monthly_Sales) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Running_Total_Sales
FROM MonthlySales
ORDER BY
    Order_Year,
    Order_Month;

-- What is the 3-month moving average of sales?

WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Sales
    FROM Orders
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Monthly_Sales,
    AVG(Monthly_Sales) OVER
    (
        ORDER BY Order_Year, Order_Month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Average_3_Month
FROM MonthlySales
ORDER BY
    Order_Year,
    Order_Month;

-- Did sales increase compared to last month?

WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Sales
    FROM Orders
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Monthly_Sales,
    LAG(Monthly_Sales) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Previous_Month_Sales,
    Monthly_Sales -
    LAG(Monthly_Sales) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Sales_Change
FROM MonthlySales
ORDER BY
    Order_Year,
    Order_Month;

-- Month-over-Month Growth %
-- Instead of only the sales difference, calculate the percentage change.

WITH MonthlySales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        MONTH(Order_Date) AS Order_Month,
        SUM(Sales) AS Monthly_Sales
    FROM Orders
    GROUP BY
        YEAR(Order_Date),
        MONTH(Order_Date)
)
SELECT
    Order_Year,
    Order_Month,
    Monthly_Sales,
    LAG(Monthly_Sales) OVER
    (
        ORDER BY Order_Year, Order_Month
    ) AS Previous_Month_Sales,

    ROUND(
        (
            (Monthly_Sales -
            LAG(Monthly_Sales) OVER
            (
                ORDER BY Order_Year, Order_Month
            ))
            /
            NULLIF(
                LAG(Monthly_Sales) OVER
                (
                    ORDER BY Order_Year, Order_Month
                ),
                0
            )
        ) * 100,
        2
    ) AS MoM_Growth_Percentage
FROM MonthlySales
ORDER BY
    Order_Year,
    Order_Month;

-- Year-over-Year (YoY) Growth
-- Is annual sales growing compared to the previous year?

WITH YearlySales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        SUM(Sales) AS Yearly_Sales
    FROM Orders
    GROUP BY YEAR(Order_Date)
)
SELECT
    Order_Year,
    Yearly_Sales,
    LAG(Yearly_Sales) OVER
    (
        ORDER BY Order_Year
    ) AS Previous_Year_Sales,

    ROUND(
        (
            (Yearly_Sales -
            LAG(Yearly_Sales) OVER
            (
                ORDER BY Order_Year
            ))
            /
            NULLIF(
                LAG(Yearly_Sales) OVER
                (
                    ORDER BY Order_Year
                ),
                0
            )
        ) * 100,
        2
    ) AS YoY_Growth_Percentage
FROM YearlySales;

-- Pareto (80/20) Analysis
-- Do a small number of customers generate most of our sales?

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
),
Pareto AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        Total_Sales,

        SUM(Total_Sales) OVER
        (
            ORDER BY Total_Sales DESC
        ) AS Running_Sales,

        SUM(Total_Sales) OVER() AS Overall_Sales
    FROM CustomerSales
)
SELECT
    Customer_ID,
    Customer_Name,
    Total_Sales,
    Running_Sales,
    ROUND(
        Running_Sales * 100.0 / Overall_Sales,
        2
    ) AS Cumulative_Percentage
FROM Pareto
ORDER BY Total_Sales DESC;

-- Business Insight
-- If the first 20% of customers contribute around 80% of revenue, the business follows the Pareto Principle.
-- Categorize customers based on their lifetime sales.

WITH CustomerSales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        SUM(Sales) AS Total_Sales
    FROM Orders
    GROUP BY
        Customer_ID,
        Customer_Name
)
SELECT
    Customer_ID,
    Customer_Name,
    Total_Sales,

    CASE
        WHEN Total_Sales >= 10000 THEN 'A - High Value'
        WHEN Total_Sales >= 5000 THEN 'B - Medium Value'
        ELSE 'C - Low Value'
    END AS Customer_Class
FROM CustomerSales
ORDER BY Total_Sales DESC;