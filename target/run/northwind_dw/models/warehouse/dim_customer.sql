
    

    create  table
      "northwind"."main_warehouse"."dim_customer__dbt_tmp"
  
    
    as (
      SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    *,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM "northwind"."main_staging"."stg_customers"
    );
    
  