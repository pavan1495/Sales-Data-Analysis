-- Create Database

create database project

use project

-- Basic Data Exploration

select * from sales_matrics
select * from productline_info

-- Merging Tables Using JOIN

SELECT s.productline_id, 
       s.transaction_date,
       s.revenue,
       s.expenses,
       s.profit,
       p.category,
       p.region,
       p.product_line
FROM sales_matrics s
JOIN productline_info p
on s.productline_id = p.productline_id

-- Create a New Table 
 
select s.productline_id, 
       s.transaction_date,
       s.revenue,
       s.expenses,
       s.profit,
       p.category,
       p.region,
       p.product_line
into sales_data
from sales_matrics s
JOIN productline_info p
on s.productline_id = p.productline_id

select * from sales_data

-- Check null values

select * from sales_data
where revenue is null 
   or expenses is null
   or profit is null

-- Check Duplicate Records

select productline_id,transaction_date,count(*)
from sales_data
group by productline_id,transaction_date
having count(*)>1

--Total revenue,expense & profit

select sum(revenue) as total_revenue,sum(expenses) as total_expenses,sum(profit) as total_profit
from sales_data

--Total revenue by region

select distinct region from sales_data

select region,sum(revenue) as total_revenue
from sales_data
group by region
order by total_revenue desc

--Total profit and loss by category

 select category,sum(profit) as total_profit,
 sum(case when profit<0 then profit else 0 end) as total_loss
 from sales_data
 group by category
 order by total_profit desc

--Top & bottom performers by product_line
 --Top performers category
 select top 2 product_line,sum(profit) as total_profit
 from sales_data
 group by product_line
 order by total_profit desc
 --Bottom performers category
 select top 2 product_line,sum(profit) as total_profit
 from sales_data
 group by product_line
 order by total_profit asc

 --Top product_line inside each category 

 select category,product_line,sum(revenue) as total_revenue,sum(profit) as total_profit,
 rank () over (partition  by category order by sum(profit) desc) as rank_in_category
 from sales_data
 group by category,product_line

 --Monthly revenue trend
 
 select year(transaction_date) as year,month(transaction_date) as month,sum(revenue) as total_revenue
 from sales_data
 group by year(transaction_date),month(transaction_date)
 order by year,month
 


 
















