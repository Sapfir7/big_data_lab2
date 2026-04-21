SELECT country, count(customer_id) as customer_quantity, COUNT(customer_id) * 100.0 / SUM(COUNT(customer_id)) OVER() AS share
from snowflake.dim_customers
group by country