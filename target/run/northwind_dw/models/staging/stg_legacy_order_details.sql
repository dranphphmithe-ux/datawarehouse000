
  
  create view "northwind"."main_staging"."stg_legacy_order_details__dbt_tmp" as (
    SELECT
    'legacy' AS source_system,
    id AS order_detail_id,
    order_id,
    product_id,
    CAST(quantity AS BIGINT) AS quantity,
    CAST(unit_price AS DOUBLE) AS unit_price,
    CAST(discount AS DOUBLE) AS discount,
    status_id,
    TRY_CAST(date_allocated AS DATE) AS date_allocated,
    CAST(purchase_order_id AS VARCHAR) AS purchase_order_id,
    CAST(inventory_id AS VARCHAR) AS inventory_id
FROM "northwind"."raw"."legacy_order_details"
  );
