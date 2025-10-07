SELECT *
FROM bank_churn1;

SELECT 
    Exited,
    COUNT(*) AS total_customers,
    
    -- Numerical attributes
    ROUND(AVG(`Credit Score`), 2) AS avg_credit_score,
    ROUND(AVG(Age), 0) AS avg_age,
    ROUND(AVG(Tenure), 2) AS avg_tenure,
    ROUND(AVG(Balance), 2) AS avg_balance,
    ROUND(AVG(`Num of Products`), 2) AS avg_num_products,
    
    -- % Female and Male
    ROUND(100 * SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END)
    / COUNT(*), 2) AS perecnt_female,
    ROUND(100 * SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END)
    / COUNT(*), 2) AS perecnt_male,
    
    -- % Active Members
    ROUND(100 * SUM(CASE WHEN `Is Active Member` = 1 THEN 1 ELSE 0 END) 
    / COUNT(*), 2) AS perecnt_active_members,
    
    -- % Has Credit Card
    ROUND(100 * SUM(CASE WHEN `Has Cr Card` = 1 THEN 1 ELSE 0 END) 
    / COUNT(*), 2) AS perecnt_has_credit_card,
    
    -- % by Geography
    ROUND(100 * SUM(CASE WHEN Geography = 'France' THEN 1 ELSE 0 END)
    / COUNT(*), 2) AS perecnt_france,
    ROUND(100 * SUM(CASE WHEN Geography = 'Germany' THEN 1 ELSE 0 END)
    / COUNT(*), 2) AS perecnt_germany,
    ROUND(100 * SUM(CASE WHEN Geography = 'Spain' THEN 1 ELSE 0 END)
    / COUNT(*), 2) AS perecnt_spain
    
FROM bank_churn1
GROUP BY Exited
ORDER BY Exited ASC;

SELECT *
FROM bank_churn1;

-- Geography counts
SELECT 
    'Geography' AS category,
    Geography AS value,
    COUNT(*) AS total_customers
FROM bank_churn1
GROUP BY Geography

UNION ALL

-- Gender counts
SELECT 
    'Gender' AS category,
    Gender AS value,
    COUNT(*) AS total_customers
FROM bank_churn1
GROUP BY Gender

UNION ALL

-- Age stats 
SELECT 
    'Age Stats',
    'Maximum Age',
    MAX(Age)
FROM bank_churn1

UNION ALL

SELECT 
    'Age Stats',
    'Minimum Age',
    MIN(Age)
FROM bank_churn1;

SELECT *
FROM bank_churn1;

SELECT Geography,
	COUNT(*)AS customers,
    ROUND(100 * AVG(Exited), 2) AS churn_rate,
    ROUND(AVG(`Credit Score`), 1) AS avg_credit_score,
    ROUND(AVG(Balance), 2) AS avg_balance,
    ROUND(100 * AVG(`Has Cr Card`), 2) AS card_rate,
    ROUND(AVG(`Estimated Salary`), 1) AS avg_estimated_salary
FROM bank_churn1
GROUP BY Geography
ORDER BY churn_rate DESC;

SELECT *
FROM bank_churn1;

SELECT
  CASE
    WHEN `Is Active Member` = 0 AND `Num of Products` = 1 THEN 'Low-engagement'
    WHEN`Num of Products` >= 3 THEN 'Multi-product'
    WHEN Balance >= 100000 THEN 'High-balance'
    WHEN `Credit Score` < 500 THEN 'Low-credit'
    WHEN Age >= 50 THEN 'Senior'
    ELSE 'Core'
  END AS segment,
  
  COUNT(*)                          AS customers,
  ROUND(100 * AVG(Exited), 2)       AS churn_rate,
  ROUND(AVG(Balance), 0)            AS avg_balance,
  ROUND(AVG(`Credit Score`), 0)     AS avg_credit
FROM bank_churn1
GROUP BY segment
ORDER BY customers DESC;
