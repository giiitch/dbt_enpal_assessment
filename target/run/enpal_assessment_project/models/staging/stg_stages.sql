
  create view "postgres"."public_pipedrive_analytics"."stg_stages__dbt_tmp"
    
    
  as (
    SELECT
    stage_id,
    stage_name
FROM "postgres"."public"."stages"
  );