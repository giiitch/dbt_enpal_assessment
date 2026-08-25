-- Test: rep_sales_funnel_monthly grain (month, kpi_name, funnel_step) must be unique

SELECT
    month,
    kpi_name,
    funnel_step,
    COUNT(*) AS row_count
FROM {{ ref ('rep_sales_funnel_monthly') }}
GROUP BY month, kpi_name, funnel_step
HAVING COUNT(*) > 1