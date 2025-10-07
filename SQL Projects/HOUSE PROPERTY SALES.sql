SELECT *
FROM raw_sales;

CREATE TABLE raw_sales1
LIKE raw_sales;

INSERT raw_sales1
SELECT *
FROM raw_sales;

SELECT *
FROM raw_sales1;

ALTER TABLE raw_sales1
CHANGE COLUMN datesold `Date Sold` VARCHAR(255),
CHANGE COLUMN postcode Postcode VARCHAR(255),
CHANGE COLUMN price Price VARCHAR(255),
CHANGE COLUMN bedrooms Bedrooms VARCHAR(255);

ALTER TABLE raw_sales1
CHANGE COLUMN propertyType `Property Type` VARCHAR(255);

SELECT `Date Sold`, Postcode, Price, `Property Type`, Bedrooms,
COUNT(*) AS duplicate_count
FROM raw_sales1
GROUP BY `Date Sold`, Postcode, Price, `Property Type`, Bedrooms
HAVING COUNT(*) >1;

SELECT *
FROM raw_sales1;

SELECT `Date Sold`, 
COUNT(*) AS Total_sales
FROM raw_sales1
GROUP BY `Date Sold`
ORDER BY Total_sales DESC;

SELECT Postcode,
	AVG(Price) AS avg_price
FROM raw_sales1
GROUP BY Postcode
ORDER BY avg_price DESC
LIMIT 5;

SELECT YEAR(`Date Sold`) AS Sales_Year,
COUNT(*) AS Total_sales
FROM raw_sales1
GROUP BY Sales_Year
ORDER BY Total_sales ASC
LIMIT 1;

SELECT *
FROM (
SELECT YEAR(`Date Sold`) AS Sales_Year, Postcode, 
	AVG(Price) AS avg_price,
RANK() OVER(PARTITION BY YEAR(`Date Sold`) ORDER BY AVG(Price) DESC) AS Rank_By_Year
FROM raw_sales1
GROUP BY Sales_Year, Postcode
) AS Ranked_Postcodes
WHERE Rank_By_Year <=6;
	

