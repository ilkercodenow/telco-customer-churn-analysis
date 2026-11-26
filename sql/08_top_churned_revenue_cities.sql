-- Q8: Which top 10 cities account for the highest total revenue from churned customers?
SELECT
    city,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(
        SUM(CASE WHEN churn_label = 'Yes' THEN total_revenue::numeric ELSE 0 END),
        2
    ) AS churned_revenue
FROM telco_customers
GROUP BY city
HAVING SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) > 0
ORDER BY churned_revenue DESC
LIMIT 10;