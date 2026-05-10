# Contoso 100k Analysis

## Overview
Analysis of customer behavior, retention and lifetime value for an e-commerce company for defining strategies aimed at maximizing revenue, acquiring new customers and improving retention.

## Insights Found

### 1 - Lifetime Value

[Query](https://github.com/Felipe-Novais/Contoso-100k-Analysis/blob/main/2_ltv_analysis.sql)

<img src="images/customer_ltv.png" width="90%">

### Findings

- The high-value segment made of 25% of the customers drives 66% of revenue ($135.4M)
- The mid-value segment made of 50% of the customers drives 32% of revenue ($66.6M)
- The low-value segment made of 25% of the customers drives 2% of revenue ($4.3M)

### 2 - Customer Revenue

[Query](https://github.com/Felipe-Novais/Contoso-100k-Analysis/blob/main/3_cohort_revenue.sql)

<img src="images/customer_revenue.png" width="100%">

### Findings

- Revenue per customer is continuously decreasing over time
- More recent cohorts (2022 - 2024) are perfoming worse than ealier cohorts
- Net revenue may be increasing, but that is due to a higher number of customers, as the first purchase year revenue decreases

### 3 - Customer Retention

[Query](https://github.com/Felipe-Novais/Contoso-100k-Analysis/blob/main/4_retention_analysis.sql)

<img src="images/customer_retention.png" width="100%">

### Findings

- The cohort churn is predictable, as it is very similar throughout the years
- The retention rate is consistently low across all cohorts, which leads to sistemic retention issues but still worrisome
- Due to the most recent cohorts (2023 - 2024) also displaying the same pattern, future cohorts will problably also display the same behavior.

## Technical Details

- **Database**: PostgreSQL
- **Query Tools**: PostgreSQL, DBeaver, pgAdmin 4
- **Visualization**: Power BI
