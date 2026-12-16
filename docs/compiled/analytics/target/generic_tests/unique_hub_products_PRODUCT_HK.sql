
    
    

select
    PRODUCT_HK as unique_field,
    count(*) as n_records

from "prod"."vault"."hub_products"
where PRODUCT_HK is not null
group by PRODUCT_HK
having count(*) > 1


