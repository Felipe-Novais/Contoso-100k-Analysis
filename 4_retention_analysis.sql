WITH date_analysis AS
(
	SELECT
		customerkey,
		orderdate,
		ROW_NUMBER() OVER(PARTITION BY customerkey ORDER BY orderdate DESC) AS rn,
		first_purchase_date,
		MAX(orderdate) OVER() AS last_orderdate_general,
		cohort_year
	FROM
		cohort_analysis
), status_analysis AS
(
	SELECT
		customerkey,
		orderdate AS last_order_date,
		last_orderdate_general,
		CASE
			WHEN orderdate < last_orderdate_general - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status,
		cohort_year
	FROM
		date_analysis
	WHERE
		rn = 1 AND
		first_purchase_date < last_orderdate_general - INTERVAL '6 months'
)
SELECT
	cohort_year,	
	customer_status,
	COUNT(customerkey) AS customers_by_status,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year), 2) AS status_percentage
FROM
	status_analysis
GROUP BY
	cohort_year,
	customer_status;