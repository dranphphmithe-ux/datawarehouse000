
    

    create  table
      "northwind"."main_warehouse"."dim_employee__dbt_tmp"
  
    
    as (
      SELECT
    ROW_NUMBER() OVER (ORDER BY employee_id) AS employee_key,
    *,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM "northwind"."main_staging"."stg_employees"
    );
    
  