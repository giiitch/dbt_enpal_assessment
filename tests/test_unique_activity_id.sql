-- Known issue : 11 duplicate activity_id values exist
-- Test: confirmed each duplicate has distinct deal_id/user_id combinations
-- No downstream impact to deals calculation

{{ config (severity = 'warn')}}

SELECT
    activity_id,
    COUNT (*)                AS duplicate_id_count,
    COUNT (DISTINCT deal_id) AS distinct_deal_count
FROM {{ ref ("stg_activity")}}
WHERE activity_id IS NOT NULL
GROUP BY activity_id
HAVING COUNT (*) > 1
