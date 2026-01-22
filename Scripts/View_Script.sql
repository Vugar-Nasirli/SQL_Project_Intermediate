DROP VIEW cohort_analysis;

CREATE OR REPLACE VIEW cohort_analysis AS
SELECT DISTINCT
  CONCAT(TRIM(c.givenname), ' ', TRIM(c.surname)) AS full_name,
  c.age AS age,
  c.countryfull AS country,
  s.customerkey,
  s.orderdate,
  SUM(quantity * netprice * exchangerate) OVER(
    PARTITION BY
      s.customerkey,
      orderdate
  ) AS total_revenue,
  COUNT(*) OVER(
    PARTITION BY
      s.customerkey,
      orderdate
  ) AS order_count,
  MIN(orderdate) OVER(
    PARTITION BY
      s.customerkey
  ) AS first_purchase_date,
  EXTRACT(YEAR FROM MIN(orderdate) OVER(PARTITION BY s.customerkey)) AS cohort_year
FROM
 sales s
 LEFT JOIN customer c ON s.customerkey = c.customerkey
ORDER BY
  customerkey,
  orderdate;

SELECT * FROM cohort_analysis;




-------------------------------- Target Values of Active Customers ------------------------------
DROP VIEW target_values;

CREATE OR REPLACE VIEW target_values AS 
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
  cohort_year,
  MAX(orderdate) AS last_purchase_date
FROM
  cohort_analysis
GROUP BY
  customerkey,
  full_name,
  first_purchase_date,
  cohort_year
ORDER BY
  customerkey
),

retention_status AS 
(
SELECT
  ret.customerkey,
  ret.full_name,
  ret.last_purchase_date,
  ret.cohort_year,
  CASE
    WHEN ret.last_purchase_date < final_date THEN 'Churned'
    ELSE 'Active'
  END AS customer_status 
FROM
  retention_table ret
  CROSS JOIN date_table dt
WHERE
  ret.first_purchase_date < final_date
),

active_customers AS
(
SELECT
  customerkey,
  full_name,
  cohort_year
FROM
  retention_status
WHERE 
  customer_status = 'Active'
  AND
  cohort_year BETWEEN '2022' AND '2023'
)

SELECT
  ac.customerkey,
  full_name,
  c.countryfull,
  s.storekey,
  st.countryname,
  s.productkey,
  p.categoryname
FROM
  active_customers ac
  INNER JOIN sales s ON ac.customerkey = s.customerkey
  INNER JOIN customer c ON s.customerkey = c.customerkey
  INNER JOIN store st ON s.storekey = st.storekey
  INNER join product p ON s.productkey = p.productkey;


SELECT * FROM target_values;


