
  create view "postgres"."public_pipedrive_analytics"."int_deal_change_stage__dbt_tmp"
    
    
  as (
    SELECT
	dc.deal_id,
	dc.change_time                              AS reporting_time,
	DATE_TRUNC('MONTH', dc.change_time)::DATE   AS month,
	s.stage_name                                AS kpi_name,
	s.stage_id::NUMERIC                         AS funnel_step
FROM "postgres"."public_pipedrive_analytics"."stg_deal_changes" dc
INNER JOIN "postgres"."public_pipedrive_analytics"."stg_stages" s
	ON dc.new_value::INT = s.stage_id -- cast to INT since new_value is originally var_char. join to stages to get stage_name
WHERE changed_field_key = 'stage_id' -- keep only stage-change events, ignore other field changes
  );