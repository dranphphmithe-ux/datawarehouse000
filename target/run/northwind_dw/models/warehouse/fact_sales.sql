
    

    create  table
      "northwind"."main_warehouse"."fact_sales__dbt_tmp"
  
    
    as (
      WITH all_orders AS (
    SELECT * FROM "northwind"."main_staging"."stg_orders"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_orders"
),
all_order_details AS (
    SELECT * FROM "northwind"."main_staging"."stg_order_details"
    UNION ALL
    SELECT * FROM "northwind"."main_staging"."stg_legacy_order_details"
)
SELECT
    d.date_key AS order_date_key,
    c.customer_key,
    e.employee_key,
    p.product_key,
    COALESCE(s.shipper_key, 0) AS shipper_key,
    od.source_system,
    od.order_id,
    od.quantity,
    od.unit_price,
    od.discount,
    od.quantity * od.unit_price * (1 - od.discount) AS net_amount,
    od.status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM all_order_details od
INNER JOIN all_orders o
    ON od.source_system = o.source_system
    AND od.order_id = o.order_id
INNER JOIN "northwind"."main_warehouse"."dim_date" d
    ON o.order_date = d.full_date
INNER JOIN "northwind"."main_warehouse"."dim_customer" c
    ON o.customer_id = c.customer_id
INNER JOIN "northwind"."main_warehouse"."dim_employee" e
    ON o.employee_id = e.employee_id
INNER JOIN "northwind"."main_warehouse"."dim_product" p
    ON od.product_id = p.product_id
LEFT JOIN "northwind"."main_warehouse"."dim_shipper" s
    ON o.shipper_id = s.shipper_id
    );
    
  