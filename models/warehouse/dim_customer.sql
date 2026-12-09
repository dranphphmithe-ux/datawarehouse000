SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    *,
    CURRENT_TIMESTAMP AS insertion_timestamp
FROM {{ ref('stg_customers') }}