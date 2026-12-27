
use zepto_sql_project;
rename table zepto_v2 to zepto_sql;
select * from zepto_sql;
select count(*) from zepto_sql;
select * from zepto_sql limit 10;
select distinct category from zepto_sql;
select name,mrp,discountPercent 
from zepto_sql
order by discountPercent desc
limit 10;
select category, count(*) as total_products
from zepto_sql
group by category
order by total_products desc;
select name ,category
from zepto_sql 
where outOFstock =1;
select category, round(avg(discountedSellingPrice),2) as avg_price
from zepto_sql 
group by category;
