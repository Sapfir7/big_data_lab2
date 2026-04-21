SELECT pc.category_id, pc.category_name as category_name, SUM(s.quantity) as sales_count 
from snowflake.fact_sales s 
left join snowflake.dim_products p on p.product_id = s.product_id 
left join snowflake.dim_product_categories pc on pc.category_id = p.category_id 
group by pc.category_id, pc.category_name
order by pc.category_id