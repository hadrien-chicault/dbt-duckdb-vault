
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    LINK_ORDER_CUSTOMER_HK as unique_field,
    count(*) as n_records

from "prod"."vault"."link_order_customer"
where LINK_ORDER_CUSTOMER_HK is not null
group by LINK_ORDER_CUSTOMER_HK
having count(*) > 1



  
  
      
    ) dbt_internal_test