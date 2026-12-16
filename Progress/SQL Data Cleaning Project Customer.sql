 # SQL Data Cleaning Project
 
CREATE DATABASE sales_analytics;
USE sales_analytics;
# Start by doing the customers table
select *
from sales_analytics.customers
;

#Start by removing duplicates
# First create a copy of the raw data
create table customers_copy
like customers;
insert customers_copy
select *
from customers
;
select *
from sales_analytics.customers_copy;

#Identifying duplicates
with duplicates_cte as (
select *,
row_number() over(partition by customer_id,customer_name,gender,age,email,phone,city,country,segment,signup_date) as row_num
from sales_analytics.customers_copy
)
select *
from duplicates_cte
where row_num>1
;
select *
from sales_analytics.customers_copy
where customer_id like '%053'
;

#Have identified duplicates now i have to delete them by first creating a copy pf customers_copy
create table customers_copy2 (
customer_id text,
customer_name text,
gender text,
age int,
email text,
phone text,
city text,
country text,
segment text,
signup_date text
)
;
ALTER TABLE customers_copy2
ADD COLUMN row_num INT;
select *
from sales_analytics.customers_copy2
;
insert customers_copy2
select *,
row_number() over(partition by customer_id,customer_name,gender,age,email,phone,city,country,segment,signup_date) as row_num
from sales_analytics.customers_copy
;
# deleting duplicates data
delete
from sales_analytics.customers_copy2
where row_num >1
;
select *
from sales_analytics.customers_copy2
where row_num >1
;
SELECT COUNT(*) FROM customers_copy;
SELECT COUNT(*) FROM customers_copy2;


# Standardizing ->  Finding issues in your data and fixing them
# Some gender columns had blanks, so i tried finding if that same person did do transaction at the other time
# Gender Column
select *
from sales_analytics.customers_copy2
where gender = '' or gender is null
;
select *
from sales_analytics.customers_copy2 as c1
join sales_analytics.customers_copy2 as c2
on c1.customer_name = c2.customer_name
where c1.gender = '' and c2.gender is not null
;
with duplicates_cte as (
select *,
row_number() over(partition by customer_name) as row_num2
from sales_analytics.customers_copy2
)
select *
from duplicates_cte
where row_num2>1
;
update sales_analytics.customers_copy2
set gender = null
where trim(gender) = ''
;
#Email Column
select *
from sales_analytics.customers_copy2
where email is null or email =''
;
# Checking for proper email format
select *
from sales_analytics.customers_copy2
where email not like '%@%.%'
;
# Onto phone number column
select *
from sales_analytics.customers_copy2
where phone is null or phone = ''
;
update sales_analytics.customers_copy2
set phone = null
where  phone is null or phone = ''
;
select length(phone),customer_name,phone,country as count
from sales_analytics.customers_copy2
;
# City column
select *
from sales_analytics.customers_copy2
where city is null or city = ''
;
update sales_analytics.customers_copy2
set city = null
where city is null or city = ''
;

# Country column
select *
from sales_analytics.customers_copy2
where country = '' or country is null
;
update sales_analytics.customers_copy2
set country = 'USA'
where city = 'Los Angeles' or city = 'Tokyo' or city = 'Chicago' or city = 'Houston'
;
update sales_analytics.customers_copy2
set country = 'Australia'
where city = 'Sydney' or city = 'Melbourne'
;

update sales_analytics.customers_copy2
set country = 'Germany'
where city = 'Berlin' or city = 'Munich';
update sales_analytics.customers_copy2
set country = 'India'
where city = 'Mumbai'or city = 'Bengaluru' or city = 'Chennai';
update sales_analytics.customers_copy2
set country = 'Canada'
where city = 'Toronto'
; 

select *
from sales_analytics.customers_copy2
order by 1
;

alter table sales_analytics.customers_copy2
drop row_num
;

select *
from sales_analytics.customers_copy2
where country = 'Australia'
;

