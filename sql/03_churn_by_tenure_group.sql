-- Q3: Which tenure groups have the highest churn rate?
SELECT
    CASE
        WHEN tenure_in_months <= 6 THEN '0-6 Months'
        WHEN tenure_in_months <= 12 THEN '7-12 Months'
        WHEN tenure_in_months <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY
    CASE
        WHEN tenure_in_months <= 6 THEN '0-6 Months'
        WHEN tenure_in_months <= 12 THEN '7-12 Months'
        WHEN tenure_in_months <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END
ORDER BY tenure_group;