SELECT
    activity_id,
    type             AS activity_type_key,
    assigned_to_user AS user_id,
    deal_id,
    done,
    due_to
FROM {{ source('postgres_public','activity') }}