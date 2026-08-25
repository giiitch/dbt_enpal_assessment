
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Test: rep_sales_funnel_monthly grain (month, kpi_name, funnel_step) must be unique

SELECT
    month,
    kpi_name,
    funnel_step,
    COUNT(*) AS row_count
FROM "postgres"."public_pipedrive_analytics"."rep_sales_funnel_monthly"
GROUP BY month, kpi_name, funnel_step
HAVING COUNT(*) > 1
  
  
      
    ) dbt_internal_test