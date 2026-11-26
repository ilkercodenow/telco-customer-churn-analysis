-- Q4: What are the top 10 specific churn reasons and their average monthly charges?
SELECT
    churn_category,
    churn_reason,
    COUNT(*) AS churned_customers,
    ROUND(AVG(monthly_charge)::numeric, 2) AS avg_monthly_charge
FROM telco_customers
WHERE churn_label = 'Yes'
GROUP BY churn_category, churn_reason
ORDER BY churned_customers DESC
LIMIT 10;