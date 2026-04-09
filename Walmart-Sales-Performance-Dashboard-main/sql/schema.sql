CREATE DATABASE walmart;

USE walmart;

DROP TABLE IF EXISTS walmart_sales;

CREATE TABLE walmart_sales(
	Store int,
    Date Date,
    Weekly_Sales double,
    Holiday_Flag int,
    Temperature double,
    Fuel_Price double,
    CPI double,
    Unemployment double
);

