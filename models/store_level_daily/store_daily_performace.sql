{{ config(materialized='table') }}


select 
    date(order_date) as date,
    store_id,
    sum(case when delivery_status = 'On Time' then 1 else 0 end) as on_time_delivries,
    sum(case when delivery_status <> 'On Time' then 1 else 0 end) as late_delivries
from {{source('qcommerce','blinkit_orders')}}
group by 1,2
order by 1,2
