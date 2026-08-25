
  create view "postgres"."public_pipedrive_analytics"."stg_activity__dbt_tmp"
    
    
  as (
    SELECT
    activity_id,
    type             AS activity_type_key,
    assigned_to_user AS user_id,
    deal_id,
    done,
    due_to
FROM "postgres"."public"."activity"
  );