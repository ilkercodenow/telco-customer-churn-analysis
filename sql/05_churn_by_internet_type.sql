-- Q5: How do churn rate and average monthly charge differ across internet service types?
SELECT
    COALESCE(internet_type, 'No Internet Service') AS internet_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(monthly_charge)::numeric, 2) AS avg_monthly_charge
FROM telco_customers
GROUP BY COALESCE(internet_type, 'No Internet Service')
ORDER BY churn_rate_pct DESC;