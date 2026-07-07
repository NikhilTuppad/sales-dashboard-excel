-- =====================================================
-- Sales Data Analysis using SQL
-- Dataset: Sample Superstore
-- Author: Nikhil Sunil Tuppad
-- =====================================================

-- Query 1: View all records
SELECT * FROM superstore;

-- Query 2: Total Orders
SELECT COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

-- Query 3: Total Customers
SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM superstore;

-- Query 4: Total Sales
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;

-- Query 5: Total Profit
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;

-- Query 6: Average Sales
SELECT ROUND(AVG(Sales),2) AS Average_Sales
FROM superstore;

-- Query 7: Average Profit
SELECT ROUND(AVG(Profit),2) AS Average_Profit
FROM superstore;

-- Query 8: Category-wise Sales
SELECT Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Query 9: Category-wise Profit
SELECT Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Query 10: Sub-Category Sales
SELECT `Sub-Category`,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY `Sub-Category`
ORDER BY Total_Sales DESC;

-- Query 11: Top 10 Products by Sales
SELECT `Product Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Sales DESC
LIMIT 10;

-- Query 12: Top 10 Customers by Sales
SELECT `Customer Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Sales DESC
LIMIT 10;

-- Query 13: Region-wise Sales
SELECT Region,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY Region
ORDER BY Sales DESC;

-- Query 14: Region-wise Profit
SELECT Region,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY Region
ORDER BY Profit DESC;

-- Query 15: State-wise Sales
SELECT State,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY State
ORDER BY Sales DESC;

-- Query 16: Top 10 Cities by Sales
SELECT City,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY City
ORDER BY Sales DESC
LIMIT 10;

-- Query 17: Sales by Segment
SELECT Segment,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY Segment
ORDER BY Sales DESC;

-- Query 18: Profit by Segment
SELECT Segment,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY Segment
ORDER BY Profit DESC;

-- Query 19: Ship Mode Analysis
SELECT `Ship Mode`,
COUNT(*) AS Orders
FROM superstore
GROUP BY `Ship Mode`
ORDER BY Orders DESC;

-- Query 20: Average Discount by Category
SELECT Category,
ROUND(AVG(Discount),2) AS Avg_Discount
FROM superstore
GROUP BY Category;

-- Query 21: Top Discounted Orders
SELECT `Order ID`,
Discount,
Sales
FROM superstore
ORDER BY Discount DESC
LIMIT 10;

-- Query 22: Monthly Sales Trend
SELECT
YEAR(`Order Date`) AS Year,
MONTH(`Order Date`) AS Month,
ROUND(SUM(Sales),2) AS Sales
FROM superstore
GROUP BY Year,Month
ORDER BY Year,Month;

-- Query 23: Year-wise Profit
SELECT
YEAR(`Order Date`) AS Year,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY Year;

-- Query 24: Average Quantity Ordered
SELECT ROUND(AVG(Quantity),2) AS Average_Quantity
FROM superstore;

-- Query 25: Top Selling States
SELECT State,
SUM(Quantity) AS Quantity_Sold
FROM superstore
GROUP BY State
ORDER BY Quantity_Sold DESC;

-- Query 26: Highest Profit Order
SELECT `Order ID`,
`Customer Name`,
Profit
FROM superstore
ORDER BY Profit DESC
LIMIT 1;

-- Query 27: Products with Loss
SELECT `Product Name`,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY `Product Name`
HAVING Profit < 0
ORDER BY Profit;

-- Query 28: Orders with Sales Greater Than 1000
SELECT `Order ID`,
`Customer Name`,
Sales
FROM superstore
WHERE Sales > 1000
ORDER BY Sales DESC;

-- Query 29: Top 5 Most Profitable Products
SELECT `Product Name`,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY `Product Name`
ORDER BY Profit DESC
LIMIT 5;

-- Query 30: Top 5 Least Profitable Products
SELECT `Product Name`,
ROUND(SUM(Profit),2) AS Profit
FROM superstore
GROUP BY `Product Name`
ORDER BY Profit ASC
LIMIT 5;