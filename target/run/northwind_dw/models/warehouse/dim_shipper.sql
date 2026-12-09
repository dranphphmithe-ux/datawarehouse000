
    

    create  table
      "northwind"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      -- มิติบริษัทขนส่ง: 1 แถว = บริษัทขนส่ง 1 ราย + แถว Unknown 1 แถว
SELECT
    ROW_NUMBER() OVER (ORDER BY shipper_id) AS shipper_key,
    shipper_id,
    shipper_company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    home_phone,
    mobile_phone,
    fax_number,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region,
    web_page,
    notes,
    attachments,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM "northwind"."main_staging"."stg_shippers"

UNION ALL

SELECT
    0 AS shipper_key,
    NULL AS shipper_id,
    'Unknown' AS shipper_company,
    NULL AS last_name,
    NULL AS first_name,
    NULL AS email_address,
    NULL AS job_title,
    NULL AS business_phone,
    NULL AS home_phone,
    NULL AS mobile_phone,
    NULL AS fax_number,
    NULL AS address,
    NULL AS city,
    NULL AS state_province,
    NULL AS zip_postal_code,
    NULL AS country_region,
    NULL AS web_page,
    NULL AS notes,
    NULL AS attachments,
    CURRENT_TIMESTAMP AS insertion_timestamp
    );
    
  