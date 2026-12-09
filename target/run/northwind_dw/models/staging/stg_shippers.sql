
  
  create view "northwind"."main_staging"."stg_shippers__dbt_tmp" as (
    SELECT
    id AS shipper_id,
    company AS shipper_company,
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
    attachments
FROM "northwind"."raw"."shippers"
  );
