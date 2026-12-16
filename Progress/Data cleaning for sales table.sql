# Data cleaning for sales table
select *
from sales_analytics.sales
;
# Create a copy of raw data
create table sales_copy
like sales;

insert sales_analytics.sales_copy
select *
from sales_analytics.sales
;
select *
from sales_analytics.sales_copy
;

# trying to find duplicates
with cte_duplicates as (
select *,
row_number() over(partition by order_id,customer_id,product_id,order_date,ship_date,region,ship_mode,quantity,unit_price,discount,sales_amount) as row_num
from sales_analytics.sales_copy2
)
select *
from cte_duplicates
where row_num>1
;

# Found some duplicated tables
create table sales_copy2
like sales_copy
;
insert sales_analytics.sales_copy2
select *
from sales_analytics.sales_copy2
;

select *
from sales_analytics.sales_copy2
;
alter table sales_analytics.sales_copy2
add column row_num int
;
insert sales_analytics.sales_copy2
select *,
row_number() over(partition by order_id,customer_id,product_id,order_date,ship_date,region,ship_mode,quantity,unit_price,discount,sales_amount) as row_num
from sales_analytics.sales_copy
;
delete 
from sales_analytics.sales_copy2
where row_num >1
;
select *
from sales_analytics.sales_copy2
where row_num >1;

#Standardization

select s0.customer_id,region,ship_date,customer_name,city,country,c0.customer_id
from sales_analytics.sales_copy2 as s0
join sales_analytics.customers_copy2 c0
on s0.customer_id = c0.customer_id
where s0.region is null and c0.country is not null
;
update sales_analytics.sales_copy2 as s1
join sales_analytics.customers_copy2 as c1
on s1.customer_id = c1.customer_id
set s1.region = 'Europe'
where c1.country in ('Germany','France','UK')
;

update sales_analytics.sales_copy2 as s1
join sales_analytics.customers_copy2 as c1
on s1.customer_id = c1.customer_id
set s1.region = 'North America'
where c1.country in ('USA','Canada')
;

update sales_analytics.sales_copy2 as s1
join sales_analytics.customers_copy2 as c1
on s1.customer_id = c1.customer_id
set s1.region = 'Asia Pacific'
where c1.country in ('India','Singapore','Australia')
;

select *
from sales_analytics.sales_copy2
where ship_mode ='' or ship_mode is null
;
update sales_analytics.sales_copy2
set ship_mode = null
where ship_mode ='' or ship_mode is null
;

alter table sales_analytics.sales_copy2
drop row_num
;
