
  create view "postgres"."public_pipedrive_analytics"."int_sales_call_activity__dbt_tmp"
    
    
  as (
    SELECT
	a.deal_id,
	a.due_to                                AS reporting_time, -- due date used as a proxy for completion time, source has no actual completion timestamp
	DATE_TRUNC('MONTH', a.due_to)::DATE     AS month,
	am.kpi_name,
	am.funnel_step
FROM "postgres"."public_pipedrive_analytics"."stg_activity" a
INNER JOIN "postgres"."public_pipedrive_analytics"."seed_map_activity_stage" am
	ON a.activity_type_key = am.activity_type_key 
WHERE a.done = true -- only completed sales calls count toward the funnel
  );