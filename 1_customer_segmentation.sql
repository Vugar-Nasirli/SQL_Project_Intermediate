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



