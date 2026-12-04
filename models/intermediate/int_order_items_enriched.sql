WITH order_items AS (
SELECT
    order_item_id,
    order_id,
    customer_id,
    product_id,
    CASE WHEN order_status = 'Complete' THEN sale_price END AS revenue_complete,
    CASE WHEN order_status = 'Cancelled' THEN sale_price END AS revenue_cancelled,
    CASE WHEN order_status = 'Returned' THEN sale_price END AS revenue_returned,
    order_status,
    sale_price
FROM {{ ref('stg_order_items') }}
),
orders AS (
SELECT
    order_id,
    customer_id,
    order_status,  
    gender,
    created_at,
    DATE_TRUNC(DATE(created_at), MONTH) AS order_month,
    delivered_at
FROM {{ ref('stg_orders') }}
),
products AS (
SELECT
    product_id,
    cost,
    product_category,
    brand
FROM {{ ref('stg_products') }}
)
SELECT
    a.order_item_id,
    a.order_id,
    a.customer_id,
    a.product_id,
    a.revenue_complete,
    a.revenue_cancelled,
    a.revenue_returned,
    a.order_status,
    a.sale_price,
    b.gender,
    b.created_at,
    b.delivered_at,
    c.product_category,
    c.brand
FROM order_items a
LEFT JOIN orders b ON a.order_id = b.order_id
LEFT JOIN products c ON a.product_id = c.product_id
