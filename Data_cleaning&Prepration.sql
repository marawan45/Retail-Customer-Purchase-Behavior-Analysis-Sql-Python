--Data Cleaning and Preparation for Retail Sales Analysis
-- Remove missing Customer IDs
DELETE FROM retail_sales
WHERE CustomerID IS NULL;

-- Remove canceled or return transactions (negative quantities)
DELETE FROM retail_sales
WHERE Quantity <= 0;

-- Remove zero or negative prices
DELETE FROM retail_sales
WHERE UnitPrice <= 0;

-- Add a TotalPrice column
ALTER TABLE retail_sales ADD COLUMN TotalPrice FLOAT;
UPDATE retail_sales SET TotalPrice = Quantity * UnitPrice;

---------------------Time-based Revenue Analysis--------------------------------------------
-- Monthly revenue
SELECT
    DATE_TRUNC('month', InvoiceDate) AS Month,
    ROUND(SUM(TotalPrice), 2) AS MonthlyRevenue
FROM retail_sales
GROUP BY 1
ORDER BY 1;

-- Daily revenue
SELECT
    DATE(InvoiceDate) AS Day,
    ROUND(SUM(TotalPrice), 2) AS DailyRevenue
FROM retail_sales
GROUP BY 1
ORDER BY 1;

----------------------------------------------------------------------
------------------Customer and Product Insights--------------------------------------------
-- Top 10 selling products
SELECT
    Description,
    SUM(Quantity) AS TotalSold
FROM retail_sales
GROUP BY Description
ORDER BY TotalSold DESC
LIMIT 10;

-- Top 10 customers by total spending
SELECT
    CustomerID,
    ROUND(SUM(TotalPrice), 2) AS TotalSpent
FROM retail_sales
GROUP BY CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;

--------------------------Country-Level Analysis----------------------------------------------
-- Revenue by country
SELECT
    Country,
    ROUND(SUM(TotalPrice), 2) AS Revenue,
    COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM retail_sales
GROUP BY Country
ORDER BY Revenue DESC;

-- Average order value per country
SELECT
    Country,
    ROUND(SUM(TotalPrice)/COUNT(DISTINCT InvoiceNo), 2) AS AvgOrderValue
FROM retail_sales
GROUP BY Country
ORDER BY AvgOrderValue DESC;


-- Average revenue per customer
SELECT
    ROUND(SUM(TotalPrice) / COUNT(DISTINCT CustomerID), 2) AS AvgRevenuePerCustomer
FROM retail_sales;

-- Average number of orders per customer
SELECT
    ROUND(COUNT(DISTINCT InvoiceNo)::numeric / COUNT(DISTINCT CustomerID), 2) AS AvgOrdersPerCustomer
FROM retail_sales;




------Time-to-Repeat Purchase (Customer Retention) Analysis------------------------------

-- Average number of days between two purchases for each customer
WITH purchases AS (
  SELECT
      CustomerID,
      InvoiceNo,
      MIN(InvoiceDate) AS OrderDate
  FROM retail_sales
  GROUP BY CustomerID, InvoiceNo
),
diffs AS (
  SELECT
      CustomerID,
      OrderDate,
      LAG(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS PrevOrderDate
  FROM purchases
)
SELECT
    CustomerID,
    ROUND(AVG(DATE_PART('day', OrderDate - PrevOrderDate)), 1) AS AvgDaysBetweenOrders
FROM diffs
WHERE PrevOrderDate IS NOT NULL
GROUP BY CustomerID
ORDER BY AvgDaysBetweenOrders;



---------------------------------------------------------------------------
---------Monthly Growth Rate (MoM) Analysis--------------------------------
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', InvoiceDate) AS Month,
        SUM(TotalPrice) AS Revenue
    FROM retail_sales
    GROUP BY 1
    ORDER BY 1
),
growth AS (
    SELECT
        Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Month) AS PrevMonthRevenue
    FROM monthly_revenue
)
SELECT
    Month,
    Revenue,
    ROUND(((Revenue - PrevMonthRevenue) / PrevMonthRevenue) * 100, 2) AS GrowthRate
FROM growth
WHERE PrevMonthRevenue IS NOT NULL;
