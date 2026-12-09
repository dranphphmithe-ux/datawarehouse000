select source_system, order_id, product_key, count(*) as n
from {{ ref('fact_sales') }}
GROUP BY source_system, order_id, product_key
HAVING COUNT(*) > 1