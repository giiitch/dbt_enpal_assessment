
  create view "postgres"."public_pipedrive_analytics"."stg_users__dbt_tmp"
    
    
  as (
    SELECT
    id       AS user_id,
    name     AS user_name,
    email    AS user_email,
    modified AS user_modified_datetime
FROM "postgres"."public"."users"
  );