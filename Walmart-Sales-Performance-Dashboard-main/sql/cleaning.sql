USE walmart;

SET SQL_SAFE_UPDATES = 0;

UPDATE walmart_sales
SET Date = STR_TO_DATE(Date, "%d-%m-%Y");

ALTER TABLE walmart_sales
MODIFY COLUMN Date Date;

UPDATE walmart_sales
SET Holiday_Flag = 0
WHERE Holiday_Flag IS NULL;

DELETE FROM walmart_sales
WHERE Weekly_Sales < 0;

UPDATE walmart_sales
SET 
	Temperature = NULLIF(Temperature, 0),
    Fuel_Price = NULLIF(Fuel_Price, 0),
	cpi = NULLIF(cpi, 0),
    Unemployment = NULLIF(Unemployment, 0);
