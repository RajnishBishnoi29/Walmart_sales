USE walmart;

#Total records 
SELECT COUNT(*) AS Total_Records FROM walmart_sales;

#Date range
SELECT 
	MIN(Date) AS Start_Date, 
    MAX(Date) AS End_Date
FROM walmart_sales;

#Distinct Store
SELECT DISTINCT Store FROM walmart_sales
ORDER BY Store;

#Total Sales by Store
SELECT 
	Store,
    ROUND(SUM(COALESCE(weekly_sales, 0)), 2) AS Total_Sales
FROM walmart_sales
GROUP BY Store
ORDER BY Total_Sales DESC;

#Monthly Sales by Store
SELECT
	Store, 
    DATE_FORMAT(Date, "%Y-%m") AS Period,
    ROUND(SUM(Weekly_Sales), 2) AS Monthly_Sales
FROM walmart_sales
GROUP BY Store, Period
ORDER BY Store;

#Yearly Sales Growth Rate
WITH yearly_sales AS(
	SELECT 
		Store, 
        YEAR(Date) AS Year,
        ROUND(SUM(Weekly_Sales), 2) AS Total_Yearly_Sales
	FROM walmart_sales
    GROUP BY Store, Year
),
prev_sales AS(
	SELECT 
		Store, 
        Year, 
        Total_Yearly_Sales AS Current_Year_Sales,
        LAG(Total_Yearly_Sales) OVER(PARTITION BY Store ORDER BY Year) AS Prev_Year_Sales
	FROM yearly_sales
)
SELECT 
	Store,
    Year, 
    ROUND((Current_Year_Sales - Prev_Year_Sales) * 100 / Prev_Year_Sales, 2) AS Yearly_growth_pct
FROM prev_sales;

#Holiday Sales
SELECT 
	Holiday_Flag,
    YEAR(date) AS Year,
    ROUND(SUM(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY Holiday_Flag, Year;

#Sales based on Temperature
SELECT
	Temperature,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY Temperature
ORDER BY Avg_Sales DESC;

#Sales based on cpi
SELECT
	cpi,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY cpi
ORDER BY Avg_Sales DESC;

#Sales based on Fuel_Price
SELECT
	Fuel_Price,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY Fuel_Price
ORDER BY Avg_Sales DESC;

#Sales based on Unemployment
SELECT
	Unemployment,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY Unemployment
ORDER BY Avg_Sales DESC;

SELECT 
	Store,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales,
    ROUND(MIN(Weekly_Sales), 2) AS Min_Sales,
    ROUND(MAX(Weekly_Sales), 2) AS Max_Sales
FROM walmart_sales
GROUP BY Store
ORDER BY Store;
