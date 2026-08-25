SELECT
    id      AS activity_type_id,
    name    AS activity_type_name,
    active  AS activity_active,
    type    AS activity_type_key
FROM "postgres"."public"."activity_types"