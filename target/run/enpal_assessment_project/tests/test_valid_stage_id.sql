
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Test: every stage_id in stg_deal_changes must exist in stg_stages

SELECT
    dc.*
FROM "postgres"."public_pipedrive_analytics"."stg_deal_changes" dc
LEFT JOIN "postgres"."public_pipedrive_analytics"."stg_stages" s
    ON dc.new_value::INT = s.stage_id
WHERE changed_field_key = 'stage_id'
    AND s.stage_id IS NULL
  
  
      
    ) dbt_internal_test