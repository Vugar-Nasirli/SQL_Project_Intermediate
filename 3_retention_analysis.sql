---------------------- Customers retention status -----------------------------

WITH date_table AS
(
SELECT
  MAX(orderdate) - INTERVAL '6 month' AS final_date
FROM
  sales
),

retention_table AS
(
SELECT
  customerkey,
  full_name,
  first_purchase_date,
  MAX(orderdate) AS last_purchase_date
FROM
  cohort_analysis
GROUP BY
  customerkey,
  full_name,
  first_purchase_date
ORDER BY
  customerkey
)

SELECT
  ret.customerkey,
  ret.full_name,
  ret.last_purchase_date,
  CASE
    WHEN ret.last_purchase_date < final_date THEN 'Churned'
    ELSE 'Active'
  END AS customer_status 
FROM
  retention_table ret
  CROSS JOIN date_table dt
WHERE
  ret.first_purchase_date < final_date;



--------------------- Churned and Active customer percentage -------------------

WITH date_table AS
(
SELECT
  MAX(orderdate) - INTERVAL '6 month' AS final_date
FROM
  sales
),

retention_table AS
(
SELECT
  customerkey,
  full_name,
  first_purchase_date,
  MAX(orderdate) AS last_purchase_date
FROM
  cohort_analysis
GROUP BY
  customerkey,
  full_name,
  first_purchase_date
ORDER BY
  customerkey
),

retention_status AS
(
SELECT
  ret.customerkey,
  ret.full_name,
  ret.last_purchase_date,
  CASE
    WHEN ret.last_purchase_date < final_date THEN 'Churned'
    ELSE 'Active'
  END AS customer_status 
FROM
  retention_table ret
  CROSS JOIN date_table dt
WHERE
  ret.first_purchase_date < final_date
)

SELECT
  customer_status,
  COUNT(customerkey) AS customer_count,
  ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER() * 100, 2) AS percentage
FROM
  retention_status
GROUP BY
  customer_status;



--------------------- Retention Status by Cohort Year --------------------------

WITH date_table AS
(
SELECT
  MAX(orderdate) - INTERVAL '6 month' AS final_date
FROM
  sales
),

retention_table AS
(
SELECT
  customerkey,
  full_name,
  first_purchase_date,
  MAX(orderdate) AS last_purchase_date
FROM
  cohort_analysis
GROUP BY
  customerkey,
  full_name,
  first_purchase_date
ORDER BY
  customerkey
),

retention_status AS
(
SELECT
  ret.customerkey,
  ret.full_name,
  ret.last_purchase_date,
  CASE
    WHEN ret.last_purchase_date < final_date THEN 'Churned'
    ELSE 'Active'
  END AS customer_status 
FROM
  retention_table ret
  CROSS JOIN date_table dt
WHERE
  ret.first_purchase_date < final_date
)

SELECT
  cohort_year,
  customer_status,
  COUNT(DISTINCT rs.customerkey) AS customer_count,
  ROUND(COUNT(DISTINCT rs.customerkey) / SUM(COUNT(DISTINCT rs.customerkey)) OVER(PARTITION BY cohort_year) * 100, 2) AS percentage
FROM
  retention_status rs 
  LEFT JOIN cohort_analysis ca ON ca.customerkey = rs.customerkey
GROUP BY
  cohort_year,
  customer_status
ORDER BY
  cohort_year;




