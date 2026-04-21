SELECT p.product_id, p.name as product_name, SUM(s.total_price) as total_price 
from snowflake.fact_sales s 
left join snowflake.dim_products p on p.product_id = s.product_id 
group by p.product_id, p.name
order by SUM(s.total_price) desc
limit 10