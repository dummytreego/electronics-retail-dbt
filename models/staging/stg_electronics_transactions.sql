{{ config(materialized='table') }}

SELECT
    transaction_id,
    transaction_date,
    product_name,
    category,
    unit_price,
    quantity,
    total_amount,
    payment_method,
    store_location
FROM {{ source('electronics', 'electronics_transactions') }}
