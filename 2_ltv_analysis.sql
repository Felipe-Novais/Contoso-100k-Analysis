WITH customer_ltv AS
(
	SELECT
		customerkey,
		full_name,
		SUM(total_net_revenue) AS total_ltv
	FROM
		cohort_analysis
	GROUP BY
		customerkey,
		full_name
), customer_segmentation AS
(
	SELECT 
		PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY total_ltv ASC) AS ltv_25th_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY total_ltv ASC) AS ltv_75th_percentile
	FROM
		customer_ltv
), customer_tier AS
(
	SELECT
		cl.*,
		CASE
			WHEN cl.total_ltv <= cs.ltv_25th_percentile THEN '1 - Low-Value'
			WHEN cl.total_ltv <= cs.ltv_75th_percentile THEN '2 - Mid-Value'
			ELSE '3 - High-Value'
		END AS value_tier
	FROM
		customer_ltv AS cl,
		customer_segmentation AS cs
)
SELECT
	value_tier,
	SUM(total_ltv) AS ltv_by_tier,
	COUNT(customerkey) AS customer_count,
	AVG(total_ltv) AS ltv_avg
FROM
	customer_tier
GROUP BY
	value_tier
ORDER BY
	value_tier DESC;