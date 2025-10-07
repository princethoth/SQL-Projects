SELECT *
FROM walmart_sales1;

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY Store, `Date`, Weekly_Sales, Holiday_Flag, Temperature, Fuel_Price, CPI, 
Unemployment) AS row_num
FROM walmart_sales1;

WITH duplicate_CTE AS 
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY Store, `Date`, Weekly_Sales, Holiday_Flag, Temperature, Fuel_Price, CPI, 
Unemployment) AS row_num
FROM walmart_sales1
)
SELECT *
FROM duplicate_CTE
WHERE row_num >1;

SELECT `date`, Weekly_Sales
FROM walmart_sales1;

SELECT SUBSTRING(`date`,  7) AS `YEAR`, 
	ROUND(SUM(Weekly_Sales),0) AS total_sales,
    ROUND(AVG(Temperature),2) AS avg_temperature 
FROM walmart_sales1
GROUP BY `YEAR`
ORDER BY 2 DESC;

SELECT *
FROM walmart_sales1;

SELECT ROUND(Temperature, 0) AS temp_rounded,
	ROUND(AVG(Weekly_sales),2) AS avg_sales
FROM walmart_sales1
GROUP BY temp_rounded
ORDER BY temp_rounded DESC;

SELECT DISTINCT Holiday_Flag,
CASE
	WHEN Holiday_Flag = 1 THEN 'Holiday'
    WHEN Holiday_Flag = 0 THEN 'No Holiday'
    END AS Holiday_Status
FROM walmart_sales1;

SELECT SUBSTRING(`date`,  7) AS `YEAR`, Holiday_Flag,
    ROUND(AVG(Weekly_sales),2) AS avg_sales
FROM walmart_sales1
GROUP BY `YEAR`, Holiday_Flag
ORDER BY `YEAR`, Holiday_Flag DESC;

SELECT ROUND(CPI, 0) AS cpi_group,
	ROUND(AVG(Weekly_sales),2) AS avg_sales
FROM walmart_sales1
GROUP BY cpi_group
ORDER BY cpi_group;

SELECT ROUND(Fuel_Price, 0) AS fuel_price_group,
	ROUND(AVG(Weekly_sales),2) AS avg_sales
FROM walmart_sales1
GROUP BY fuel_price_group
ORDER BY fuel_price_group;

SELECT ROUND(Unemployment, 0) AS Unemployment_group,
	ROUND(AVG(Weekly_sales),2) AS avg_sales
FROM walmart_sales1
GROUP BY Unemployment_group
ORDER BY Unemployment_group;
