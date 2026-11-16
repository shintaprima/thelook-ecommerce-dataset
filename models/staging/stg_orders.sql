WITH source AS (
    SELECT * FROM {{ source('thelook_ecommerce', 'orders') }}
),
renamed AS (
    SELECT 
        order_id,
        user_id AS customer_id,
        LOWER(TRIM(status)) AS order_status,
        gender,
        created_at,
        returned_at,
        shipped_at,
        delivered_at,
        num_of_item AS item_counts,
    FROM source
)
SELECT * FROM renamed