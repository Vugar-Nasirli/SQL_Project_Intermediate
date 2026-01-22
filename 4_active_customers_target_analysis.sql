
-- According to last analysis we can see that in 2022 and 2023 Ative customers should be the target of marketing department
-- And the orders from this group of customers shoul be care attention
-- The stores and products they purchase should be attention centric

-------------------------------- Target Values of Active Customers ------------------------------

SELECT * FROM target_values;

---------------------- TOP Countries with Most Customers ---------------------

SELECT
  ROW_NUMBER() OVER(ORDER BY COUNT(DISTINCT customerkey) DESC) AS rank,
  countryfull,
  COUNT(DISTINCT customerkey) AS customer_count,
  ROUND(COUNT(DISTINCT customerkey) / SUM(COUNT(DISTINCT customerkey)) OVER(), 2) AS percentage
FROM
  target_values
GROUP BY
  countryfull;



-------------------- TOP-10 Store locations with Most Customers -----------------
SELECT
  ROW_NUMBER() OVER(ORDER BY COUNT(DISTINCT customerkey) DESC) as rank,
  storekey,
  countryname,
  COUNT(DISTINCT customerkey) AS customer_count,
  ROUND(COUNT(DISTINCT customerkey) / SUM(COUNT(DISTINCT customerkey)) OVER(), 2) AS percentage
FROM
  target_values
GROUP BY
  storekey,
  countryname
LIMIT 10;




---------------------- Product Categories Distribution -------------------------
SELECT
  ROW_NUMBER() OVER(ORDER BY COUNT(DISTINCT customerkey) DESC) as rank,
  categoryname,
  COUNT(DISTINCT customerkey) AS customer_count,
  ROUND(COUNT(DISTINCT customerkey) / SUM(COUNT(DISTINCT customerkey)) OVER(), 2) AS percentage
FROM
  target_values
GROUP BY
  categoryname;








