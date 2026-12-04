SELECT
    id AS order_item_id,
    order_id,
    user_id AS customer_id,
    product_id,
    TRIM(status) AS order_status,
    sale_price
FROM {{ source('thelook_ecommerce', 'order_items') }}