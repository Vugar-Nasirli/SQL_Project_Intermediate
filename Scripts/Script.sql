-- Question 2
SELECT
	cohort_year,
	SUM(total_revenue) cohort_revenue,
	COUNT(DISTINCT customerkey) AS customer_count,
	SUM(total_revenue) / COUNT(DISTINCT customerkey) AS avg_customer_revenue
FROM 
	cohort_analysis
WHERE
	orderdate = first_purchase_date
	-- Because most of the orders are made in the first date approximately 60%
GROUP BY
	cohort_year;


-- Monthly net revenue and customers
SELECT
  DATE_TRUNC('month', orderdate)::DATE AS year_month,
  SUM(total_revenue) AS monthly_revenue,
  COUNT(DISTINCT customerkey) AS customer_count,
  SUM(total_revenue) / COUNT(DISTINCT customerkey) AS avg_customer_revenue
FROM
  cohort_analysis
GROUP BY
  year_month
ORDER BY
  year_month;


-- Data cleaning and string formatting
--coalesce(exp1, exp2, ... default_value) -> For example we need data cleaning and this function gives us the first non-null value
--nullif(exp1, default_value) -> if two value equal result give us null, if not equal give us exp1

WITH cleaned_data AS
(
  SELECT
    c.customerkey,
    SUM(quantity * netprice * exchangerate) AS all_customers_ltv,
    COALESCE(SUM(quantity * netprice * exchangerate), 0) AS cleaned_all_customers_ltv 
  FROM
    customer c
  LEFT JOIN
    sales s ON c.customerkey = s.customerkey
  GROUP BY
    c.customerkey
  ORDER BY
    c.customerkey
)

SELECT
  AVG(cleaned_all_customers_ltv) AS all_customers_avg_ltv,
  AVG(all_customers_ltv) AS spending_customers_avg_ltv
  -- AVG(NULLIF(cleaned_all_customer_ltv, 0)) AS spending_customer_ltv      This is the how nullif works, it is the kinda opposite of coalesce
FROM
  cleaned_data;



-- Question 1
WITH ltv_table AS
(
SELECT
  customerkey,
  full_name,
  SUM(total_revenue) AS customer_ltv
FROM
  cohort_analysis
GROUP BY
  customerkey,
  full_name
ORDER BY
  customerkey
),

percentiles AS
(
SELECT
  PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY customer_ltv) AS perc_25,
  PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY customer_ltv) AS perc_75
FROM
  ltv_table
),

customer_segments AS
(
SELECT
  ltv.*,
  CASE  
    WHEN customer_ltv < perc_25 THEN '1 - Low-Value'
    WHEN customer_ltv BETWEEN perc_25 AND perc_75 THEN '2 - Mid-Value'
    WHEN customer_ltv > perc_75 THEN '3 - High-Value'
  END AS customer_segment
FROM
  ltv_table ltv
  CROSS JOIN percentiles perc
)

SELECT
  customer_segment,
  SUM(customer_ltv) AS total_ltv,
  SUM(customer_ltv) / (SELECT SUM(customer_ltv) FROM ltv_table) AS ltv_percent,
  COUNT(customerkey) AS customer_count,
  SUM(customer_ltv) / COUNT(customerkey) AS avg_ltv 
FROM
  customer_segments
GROUP BY
  customer_segment
ORDER BY
  customer_segment DESC;



-- Question 3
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




-- Question 4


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
  COUNT(DISTINCT customerkey) AS customer_count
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
















