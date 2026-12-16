#Data Cleaning for Product
select *
from sales_analytics.products
;
 # Create a copy of the raw data
create table products_copy
like products
;
select *
from sales_analytics.products_copy
;
insert products_copy
select *
from sales_analytics.products
;

#Trying to find duplicates
select *,
row_number() over(partition by product_id,product_name,category,unit_price,stock_qty) as row_num
from sales_analytics.products_copy
;
with cte_duplicates as (
select *,
row_number() over(partition by product_id,product_name,category,unit_price,stock_qty) as row_num
from sales_analytics.products_copy
)
select *
from cte_duplicates
where row_num >1
;

#Found out that there are no duplicates
select *
from sales_analytics.products_copy
;
# Standardization
select *
from sales_analytics.products_copy
where supplier= '' or supplier is null
;
update sales_analytics.products_copy
set supplier = null
where supplier= '' or supplier is null
;

select *
from sales_analytics.products_copy
;
