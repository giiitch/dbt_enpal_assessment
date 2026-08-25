
  
    

  create  table "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly__dbt_tmp"
  
  
    as
  
  (
    WITH cte_combined AS (
    SELECT month, kpi_name, funnel_step, deal_id
    FROM "postgres"."public_pipedrive_analytics"."int_deal_change_stage"

    UNION ALL

    SELECT month, kpi_name, funnel_step, deal_id
    FROM "postgres"."public_pipedrive_analytics"."int_sales_call_activity"
)

SELECT
    month,
    kpi_name,
    funnel_step,
    COUNT (DISTINCT deal_id) AS deals_count
FROM cte_combined
GROUP BY month, kpi_name, funnel_step
ORDER BY month, funnel_step
  );
  