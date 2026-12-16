
    
    

select
    CUSTOMER_HK as unique_field,
    count(*) as n_records

from "prod"."vault"."hub_customers"
where CUSTOMER_HK is not null
group by CUSTOMER_HK
having count(*) > 1


