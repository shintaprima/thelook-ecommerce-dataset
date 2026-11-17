SELECT
    id AS product_id,
    cost,
    category,
    brand,
    retail_price
FROM {{ source('thelook_ecommerce', 'products') }}
