
  
  create view "northwind"."main_staging"."stg_orders__dbt_tmp" as (
    SELECT
    'current' AS source_system,
    id AS order_id,
    employee_id,
    customer_id,
    COALESCE(TRY_CAST(order_date AS DATE), TRY_STRPTIME(SPLIT_PART(order_date, ' ', 1), '%m/%d/%Y')::DATE) AS order_date,
    COALESCE(TRY_CAST(shipped_date AS DATE), TRY_STRPTIME(SPLIT_PART(shipped_date, ' ', 1), '%m/%d/%Y')::DATE) AS shipped_date,
    shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    CAST(ship_zip_postal_code AS VARCHAR) AS ship_zip_postal_code,
    ship_country_region,
    CAST(shipping_fee AS DOUBLE) AS shipping_fee,
    CAST(taxes AS DOUBLE) AS taxes,
    payment_type,
    COALESCE(TRY_CAST(paid_date AS DATE), TRY_STRPTIME(SPLIT_PART(paid_date, ' ', 1), '%m/%d/%Y')::DATE) AS paid_date,
    notes,
    CAST(tax_rate AS DOUBLE) AS tax_rate,
    tax_status_id,
    status_id AS order_status_id
FROM "northwind"."raw"."orders"
  );
