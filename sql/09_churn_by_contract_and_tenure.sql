-- Q9: How does churn rate behave across combinations of contract type and tenure segment?
WITH customer_segments AS (
    SELECT
        customer_id,
        contract,
        monthly_charge,
        churn_label,
        CASE
            WHEN tenure_in_months <= 12 THEN '0-12 Months'
            WHEN tenure_in_months <= 24 THEN '13-24 Months'
            ELSE '25+ Months'
        END AS tenure_group
    FROM telco_customers
)
SELECT
    contract,
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(AVG(monthly_charge)::numeric, 2) AS avg_monthly_charge
FROM customer_segments
GROUP BY contract, tenure_group
HAVING COUNT(*) >= 10
ORDER BY churn_rate_pct DESC;