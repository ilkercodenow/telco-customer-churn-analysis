# Telco Customer Churn Analysis (SQL, Excel & Power BI)

End-to-end customer churn analysis for a telecommunications dataset (**7,043 total customers**, **1,869 churned**, **26.54% churn rate**), combining structured SQL exploration, an executive Excel KPI summary, and an interactive Power BI dashboard to identify high-risk segments and revenue leakage.

---

## Dashboard Preview

![Telco Customer Churn Dashboard](powerbi/dashboard_preview.png)

---

## Executive KPI Overview

| Metric | Value | Notes |
| :--- | :---: | :--- |
| **Total Customers** | **7,043** | Full customer base |
| **Churned Customers** | **1,869** | `churn_label = "Yes"` |
| **Overall Churn Rate** | **26.54%** | Baseline churn rate |
| **Avg Monthly Charge** | **$64.76** | Across all customers |
| **Avg Satisfaction Score** | **3.24** | 1–5 scale |
| **Total Churned Revenue** | **$3,684,459.82** | Cumulative revenue from churned customers |

---

## Key Insights & Findings

* **Contract Risk Concentration:** `Month-to-Month` customers show a **45.84%** churn rate, compared to **10.71%** for `One Year` and **2.55%** for `Two Year` contracts.
* **Early Tenure Vulnerability:** Customers in the **0–6 Months** tenure group experience a **53.33%** churn rate, indicating early onboarding and retention friction.
* **Month-to-Month Revenue Leakage:** Within `Month-to-Month` contracts, annualized run-rate revenue lost to churned customers (**$1.45M**) slightly exceeds annualized revenue from retained customers (**$1.39M**).
* **Primary Churn Drivers:** Competitive pressure (*better devices*, *better offers*, *more data*, *higher download speeds*) and customer/service support experience (*attitude of support person*, *attitude of service provider*) rank among the top reported reasons for leaving.
* **Geographic Concentration:** Churned revenue across the top 10 cities is heavily concentrated in California, led by **San Diego** (**$385.45K**) and **Los Angeles** (**$147.09K**).
* **Data Quality Note (`satisfaction_score`):** In this dataset, scores 1–2 correspond to 100% churn and scores 4–5 correspond to 0% churn. This sharp separation is treated as a descriptive dataset characteristic / potential post-outcome alignment risk rather than a standalone pre-churn predictor.

---

## Dashboard Structure (Power BI)

The single-page executive dashboard is organized for top-down decision-making:

* **Top Filter & KPI Bar:** Interactive dropdown slicers (`Contract Type`, `Offer Type`, `Internet Type`) paired with the 6 core KPI cards.
* **Churn Rate by Contract:** Horizontal bar chart highlighting the **45.84%** `Month-to-Month` risk segment.
* **Churn Rate by Tenure Group:** Column chart tracking churn progression from **0–6 Months** (**53.33%**) to **25+ Months** (**14.04%**).
* **Churned Customers by Churn Reason:** Top 7 churn reasons ranked by churned customer count.
* **M2M Annual Revenue by Churn Status:** Comparison of annualized revenue (`monthly_charge * 12`) between churned (`Yes`, **$1.45M**) and retained (`No`, **$1.39M**) `Month-to-Month` customers.
* **Churn Rate by Contract and Tenure:** Conditional-formatted matrix showing risk intensity across contract types and tenure brackets.
* **Top 10 Cities by Churned Revenue:** Geographic bubble map highlighting regional revenue loss across top cities.

---

## Repository Contents

* `sql/` — 10 numbered SQL queries (`01` through `10`) covering KPIs, contract and tenure breakdowns, churn reasons, internet/offer segments, satisfaction scores, top churned-revenue cities, contract × tenure combinations, and `Month-to-Month` revenue impact.
* `excel/` — Executive KPI summary workbook (`telco_kpi_summary.xlsx`) used to cross-check metrics.
* `powerbi/` — Power BI report file (`.pbix`) and `dashboard_preview.png`.

---

## Tools & Skills Used

* **SQL** (aggregations, conditional filtering, segment breakdowns, revenue impact queries)
* **Microsoft Excel** (KPI validation and structured summary tables)
* **Power BI & DAX** (measures, tenure/clean category columns, conditional formatting, interactive slicers, map & matrix visuals)