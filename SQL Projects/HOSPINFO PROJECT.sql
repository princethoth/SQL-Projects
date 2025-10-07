SELECT *
FROM hospinfo;

CREATE TABLE hospinfo_staging
LIKE hospinfo;

INSERT hospinfo_staging
SELECT *
FROM hospinfo;

SELECT *
FROM hospinfo_staging;

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `provider id`, `hospital name`, address, city, state, `zip code`, 
`county name`, `phone number`, `Hospital Type`, `Hospital Ownership`) AS row_num
FROM hospinfo_staging;

WITH duplicate_CTE AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY `provider id`, `hospital name`, address, city, state, `zip code`, 
`county name`, `phone number`, `Hospital Type`, `Hospital Ownership`) AS row_num
FROM hospinfo_staging
)
SELECT *
FROM duplicate_CTE
WHERE row_num >1;

SELECT *
FROM hospinfo_staging
WHERE `county name` IS NULL OR TRIM(`County Name`) = '';

UPDATE hospinfo_staging
SET `County Name` = 'Not Available'
WHERE `County Name` IS NULL OR TRIM(`County Name`) = '';

SELECT *
FROM hospinfo_staging;

SELECT DISTINCT `Mortality national comparison`
FROM hospinfo_staging;

SELECT `Hospital Name`, `Mortality national comparison`,
CASE 
	WHEN `Mortality national comparison` = 'Below the National Average' THEN 1
    WHEN `Mortality national comparison` = 'Same as the National Average' THEN 2
    WHEN `Mortality national comparison` = 'Above the National Average' THEN 3
    ELSE 0
END AS `Mortality Score`,
DENSE_RANK() OVER (
ORDER BY 
	CASE 
	WHEN `Mortality national comparison` = 'Below the National Average' THEN 1
    WHEN `Mortality national comparison` = 'Same as the National Average' THEN 2
    WHEN `Mortality national comparison` = 'Above the National Average' THEN 3
    ELSE 0
END
) AS `Mortality Rank`
FROM hospinfo_staging;


SELECT *
FROM hospinfo_staging;

SELECT `Hospital Name`, `Readmission national comparison`,
CASE 
	WHEN `Readmission national comparison` = 'Below the National Average' THEN 1
    WHEN `Readmission national comparison` = 'Same as the National Average' THEN 2
    WHEN `Readmission national comparison` = 'Above the National Average' THEN 3
    ELSE 0
END AS `Readmission Score`,
DENSE_RANK() OVER (
ORDER BY 
	CASE 
	WHEN `Readmission national comparison` = 'Below the National Average' THEN 1
    WHEN `Readmission national comparison` = 'Same as the National Average' THEN 2
    WHEN `Readmission national comparison` = 'Above the National Average' THEN 3
    ELSE 0
END
) AS `Readmission Rank`
FROM hospinfo_staging;


SELECT DISTINCT `Patient experience national comparison`
FROM hospinfo_staging;


SELECT state, AVG(
CASE 
	WHEN `Patient experience national comparison` = 'Below the National Average' THEN 1
    WHEN `Patient experience national comparison` = 'Same as the National Average' THEN 2
    WHEN `Patient experience national comparison` = 'Above the National Average' THEN 3
    ELSE 0
END 
) AS `avg Patient experience national comparison`
FROM hospinfo_staging
GROUP BY state
ORDER BY `avg Patient experience national comparison` DESC;

SELECT COUNT(DISTINCT state) AS `total state`
FROM hospinfo_staging;

WITH `ranked hospitals` AS (
	SELECT *,
	ROW_NUMBER() OVER (PARTITION BY state ORDER BY 
    CASE 
	WHEN `Mortality national comparison` = 'Below the National Average' THEN 1
    WHEN `Mortality national comparison` = 'Same as the National Average' THEN 2
    WHEN `Mortality national comparison` = 'Above the National Average' THEN 3
    ELSE 0
    END DESC
    ) AS `rank in state`
    FROM hospinfo_staging
    )
    SELECT `Hospital Name`, State, `rank in state`
    FROM `ranked hospitals`
    WHERE `rank in state` <= 10;
    
    SELECT *
    FROM (
		SELECT `Hospital Name`, state, `Mortality national comparison`,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY 
    CASE 
	WHEN `Mortality national comparison` = 'Below the National Average' THEN 1
    WHEN `Mortality national comparison` = 'Same as the National Average' THEN 2
    WHEN `Mortality national comparison` = 'Above the National Average' THEN 3
    ELSE 0
    END
) AS `rank in state`
FROM hospinfo_staging
) ranked
WHERE `rank in state` <= 10;

SELECT *
    FROM (
		SELECT `Hospital Name`, state, `Readmission national comparison`,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY 
    CASE 
	WHEN `Readmission national comparison` = 'Below the National Average' THEN 1
    WHEN `Readmission national comparison` = 'Same as the National Average' THEN 2
    WHEN `Readmission national comparison` = 'Above the National Average' THEN 3
    ELSE 0
    END
) AS `rank in state`
FROM hospinfo_staging
) ranked
WHERE `rank in state` <= 10;

SELECT *
    FROM (
		SELECT `Hospital Name`, state, `Patient experience national comparison`,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY 
    CASE 
	WHEN `Patient experience national comparison` = 'Below the National Average' THEN 1
    WHEN `Patient experience national comparison` = 'Same as the National Average' THEN 2
    WHEN `Patient experience national comparison` = 'Above the National Average' THEN 3
    ELSE 0
    END
) AS `rank in state`
FROM hospinfo_staging
) ranked
WHERE `rank in state` <= 10;
