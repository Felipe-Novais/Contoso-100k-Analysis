DROP VIEW cohort_analysis;

CREATE VIEW cohort_analysis AS
(
	WITH order_information AS
	(
		SELECT
			customerkey,
			orderdate,
			SUM(quantity * netprice * exchangerate) AS total_net_revenue,
			COUNT(orderdate) AS num_orders
		FROM
			sales
		GROUP BY
			customerkey,
			orderdate
		ORDER BY
			customerkey ASC,
			orderdate ASC
	)
	SELECT
		o.customerkey,
		o.orderdate,
		o.total_net_revenue,
		o.num_orders,
		FIRST_VALUE(orderdate) OVER(PARTITION BY o.customerkey) AS first_purchase_date,
		EXTRACT(YEAR FROM FIRST_VALUE(orderdate) OVER(PARTITION BY o.customerkey)) AS cohort_year,
		c.countryfull,
		c.age,
		CONCAT(c.givenname, ' ', c.surname) AS full_name
	FROM
		order_information AS o
	INNER JOIN
		customer AS c
	ON
		o.customerkey = c.customerkey
);