{{ config(materialized='table') }}

SELECT
  customer_id,
  COUNT(order_id) as total_orders,
  SUM(order_total) as total_amount
FROM {{ source('qcommerce','blinkit_orders') }}
GROUP BY customer_id