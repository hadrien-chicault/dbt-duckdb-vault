
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select load_datetime
from '../data/erp/raw_order_items.csv'
where load_datetime is null



  
  
      
    ) dbt_internal_test