SELECT c.customer_id, c.first_name as customer_first_name, c.last_name as customer_last_name, SUM(s.total_price) as total_price 
from snowflake.fact_sales s 
left join snowflake.dim_customers c on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name, c.last_name
order by SUM(s.total_price) desc
limit 10