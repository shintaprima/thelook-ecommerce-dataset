SELECT
    order_id,
    user_id AS customer_id,
    product_id,
    status AS status_order,
    sale_price
FROM {{ source('thelook_ecommerce', 'order_items') }}