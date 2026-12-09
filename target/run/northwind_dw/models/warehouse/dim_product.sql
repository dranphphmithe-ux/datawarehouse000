
    

    create  table
      "northwind"."main_warehouse"."dim_product__dbt_tmp"
  
    
    as (
      SELECT
    ROW_NUMBER() OVER (ORDER BY p.product_id) AS product_key,
    p.product_id,
    p.supplier_id,
    COALESCE(s.supplier_company, 'N/A') AS supplier_company,
    p.product_code,
    p.product_name,
    p.description,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.is_discontinued,
    p.minimum_reorder_quantity,
    p.category,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM "northwind"."main_staging"."stg_products" p
LEFT JOIN "northwind"."main_staging"."stg_suppliers" s
    ON p.supplier_id = s.supplier_id
    );
    
  