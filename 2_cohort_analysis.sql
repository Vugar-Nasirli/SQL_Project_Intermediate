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


