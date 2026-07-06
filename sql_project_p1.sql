drop database if exists sql_project_p1;
create database sql_project_p1;
USE sql_project_p1;
drop table if exists retail_sales;
create table retail_sales
                 (
                 transactions_id	INT primary KEY,
                 sale_date	DATE,
                 sale_time	TIME,
                 customer_id INT,	
                 gender	VARCHAR(15),
		         age	INT,
                 category	VARCHAR(15),
                 quantity INT,
                 price_per_unit FLOAT,	
                 cogs 	FLOAT,
                 total_sale FLOAT
                 );
  select * from retail_sales; 
  select count(*) from retail_sales;
  
 -- Data Exploration & Cleaning
 
 -- let's check for null values
 select * from retail_sales
 where 
	 transactions_id is null
     or
     sale_date is null
     or
     sale_time is null
     or 
     gender is null
     or
     category is null
     or 
     quantity is null
     or 
     cogs is null
     or
     total_sale is null;
   
   DELETE  from retail_sales
   where 
   transactions_id is null
     or
     sale_date is null
     or
     sale_time is null
     or 
     gender is null
     or
     category is null
     or 
     quantity is null
     or 
     cogs is null
     or
     total_sale is null;
   
  
  -- Data Analysis & Business Key Problems
  
  -- Q-1 Retrieve all columns for sales made on '2022-11-05'.
  -- Q-2 Retrieve all transactions where the category is 'clothing' and the quantity sold is more than 3.
  -- Q-3 Calculate the total  sales for each category
  -- Q-4 Find the average age of the customers who purchased item from the 'Beauty' category.
  -- Q-5 Transactions where the total_sale is greater than 1000. 
  -- Q-6 Write a sql query to find the total number of transactions made by each gender in each category-- 
  -- Q-7 Write a sql query to calculate the average sale for each month. find out best selling month in each year
  -- Q-8 Write a sql query to find the top five customers based on the highest total sales?  
  -- Q-9 Write a sql query to find the number of unoqe customers who purchased items from each category?
  -- Q-10 Write a sql query to create each shift and number of orders?



  
  
  -- Q-1 Retrieve all columns for sales made on '2022-11-05'
  select * from retail_sales
  where sale_date = "2022-11-5";
  
  -- Q-2 Retrieve all transactions where the category is 'clothing' and the quantity sold is more than 3
  select * from retail_sales
  where category = "clothing"
  and
  sale_date between "2022-11-01" and "2022-11-30"
  and
  quantity > 3;
  
 -- Q-3 Calculate the total  sales for each category
  select category, sum(total_sale) as Total_sale, count(*) as total_number_of_sales from retail_sales
  group by 1;
  
  -- Q-4 Find the average age of the customers who purchased item from the 'Beauty' category.
  select round(avg(age), 2) as avg_age from retail_sales
  where category = "Beauty";
  
  -- Q-5 Transactions where the total_sale is greater than 1000. 
  select * from retail_sales
  where total_sale > 1000;
  -- Q-6 Write a sql query to find the total number of transactions made by each gender in each category-- 
  select gender, category, count(*) as total_transactions
  from retail_sales
  group by 1, 2
  order by gender desc;
  
  -- Q-7 Write a sql query to calculate the average sale for each month. find out best selling month in each year
  select
  year_,
  month_,
  avg_total,
  rank_
  from(
  select year(sale_date)as Year_, month(sale_date) as Month_, avg(total_sale) as avg_total,
  rank()over(partition by year(sale_date) order by avg(total_sale)) as rank_ from retail_sales
  group by 1,2) as t1
  where rank_ = 1;
  
  select year(sale_date)as Year_, month(sale_date) as Month_, avg(total_sale) as avg_total,
  rank()over(partition by year(sale_date) order by avg(total_sale)) as rank_ from retail_sales
  group by 1,2;
  
-- Q-8 Write a sql query to find the top five customers based on the highest total sales?  
select customer_id, sum(total_sale) as ttl_sale
from retail_sales
group by 1
order by ttl_sale desc
limit 5;

-- Q-9 Write a sql query to find the number of unoqe customers who purchased items from each category?
select distinct(customer_id) from retail_sales
where category = "clothing";
use sql_project_p1;
select * from retail_sales;

-- Q-10  Write a sql query to create each shift and number of orders?

select shift, count(*) from
(
select 
case
when sale_time between "06:00:00" and "11:59:59" then  "Morning"
when sale_time between "12:00:00" and "15:59:59" then "Afternoon"
when sale_time between "16:00:00" and "19:59:59" then "Evening"
else "Night"
end as shift
from retail_sales
) as t1
group by 1;

-- End Of The Project


