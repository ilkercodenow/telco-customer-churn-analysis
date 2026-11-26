-- Q6: How does churn rate change across customer satisfaction scores (1 to 5)?
SELECT
    satisfaction_score,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_customers
GROUP BY satisfaction_score
ORDER BY satisfaction_score;

-- (note: scores 1-2 come out at exactly 100% churn and 4-5 at exactly 0%, which is a very clean split for real data. 
-- this is more of a confirmation of churn than something that predicts it)
