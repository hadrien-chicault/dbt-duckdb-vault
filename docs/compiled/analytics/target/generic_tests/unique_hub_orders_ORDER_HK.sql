
    
    

select
    ORDER_HK as unique_field,
    count(*) as n_records

from "prod"."vault"."hub_orders"
where ORDER_HK is not null
group by ORDER_HK
having count(*) > 1


