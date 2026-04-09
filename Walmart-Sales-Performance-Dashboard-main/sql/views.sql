USE walmart;

#Total Sales
CREATE VIEW Total_Sales AS
SELECT 
	Store,
    ROUND(SUM(COALESCE(weekly_sales, 0)), 2) AS Total_Sales
FROM walmart_sales
GROUP BY Store
ORDER BY Total_Sales DESC;

#Monthly Total Sales
CREATE VIEW Monthly_Sales AS
SELECT
	Store, 
    DATE_FORMAT(Date, "%Y-%m") AS Period,
    ROUND(SUM(Weekly_Sales), 2) AS Monthly_Sales
FROM walmart_sales
GROUP BY Store, Period
ORDER BY Store;

#Yearly Avg Sales 
CREATE VIEW Yearly_Sales AS
SELECT
	Store, 
    YEAR(Date) AS Year,
    ROUND(AVG(Weekly_Sales), 2) AS Yearly_Sales
FROM walmart_sales
GROUP BY Store, Year;

#Holiday Sales
CREATE VIEW Holiday_Sales AS
SELECT 
	Holiday_Flag,
    YEAR(date) AS Year,
    ROUND(AVG(Weekly_Sales), 2) AS Avg_Sales
FROM walmart_sales
GROUP BY Holiday_Flag, Year;
