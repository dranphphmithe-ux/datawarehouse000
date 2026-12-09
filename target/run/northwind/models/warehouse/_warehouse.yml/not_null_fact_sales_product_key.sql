
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_key
from "northwind"."warehouse"."fact_sales"
where product_key is null



  
  
      
    ) dbt_internal_test