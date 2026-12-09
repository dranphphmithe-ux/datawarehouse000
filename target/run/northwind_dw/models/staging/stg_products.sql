
  
  create view "northwind"."main_staging"."stg_products__dbt_tmp" as (
    SELECT
    id AS product_id,
    TRY_CAST(SPLIT_PART(CAST(supplier_ids AS VARCHAR), ';', 1) AS BIGINT) AS supplier_id,
    product_code,
    REPLACE(product_name, 'Northwind Traders ', '') AS product_name,
    description,
    CAST(standard_cost AS DOUBLE) AS standard_cost,
    CAST(list_price AS DOUBLE) AS list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    CAST(discontinued AS BOOLEAN) AS is_discontinued,
    minimum_reorder_quantity,
    REPLACE(category, 'Dairy `dl_northwind`.`products`', 'Dairy products') AS category
FROM "northwind"."raw"."products"
  );
