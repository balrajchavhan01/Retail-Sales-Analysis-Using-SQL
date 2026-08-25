CREATE DATABASE IF NOT EXISTS Retails_sales;
use Retails_sales;


SELECT * FROM retails_sales;
ALTER TABLE retails_sales
change column ï»¿transactions_id  Transactions_id int;

select * from retails_sales where Transactions_id is null;
select * from retails_sales where sale_date is null;
select * from retails_sales where sale_time is null;
select * from retails_sales where customer_id is null;
select * from retails_sales where gender is null;
select * from retails_sales where age is null;
select * from retails_sales where category is null;
select * from retails_sales where quantiy is null;
select * from retails_sales where price is null;


SELECT * FROM retails_sales;
# total sales
SELECT count(Transactions_id) as total_sales
from retails_sales;

# total income
SELECT count(Transactions_id) as total_sales,sum(total_sale) as total_income
from retails_sales;



# Q1)  Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from retails_sales
where sale_date='2022-11-05';

#Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select * from retails_sales 
where category='Clothing' and quantiy>4 and YEAR(sale_date) = 2022 AND MONTH(sale_date) = 11;

# Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category, count(total_sale)
from retails_sales 
group by category; 

#Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT category,avg(age) as avg_age
FROM retails_sales
where category='Beauty';

#Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retails_sales where total_sale>1000;

# Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select gender,category,count(Transactions_id) as transcations from retails_sales
group by gender,category;

# Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select YEAR(sale_date) as year ,MONTH(sale_date) as month, avg(total_sale)as avg_sale
from retails_sales
group by year(sale_date),month(sale_date)
order by avg(total_sale) desc;

# Q.8 Write a SQL query to calculate how many year data it is.
select year(sale_date) from retails_sales group by year(sale_date);


# Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT 
    customer_id,
    SUM(total_sale) AS total_sales
FROM retails_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

# Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select * from retails_sales;
select category,count(distinct customer_id) as customer
from retails_sales
group by category;

#Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
select 
       case 
       when hour(sale_time)<12 THEN 'Morning'
       when hour(sale_time) between 12 and 17 then 'Afternoon'
       else 'Evening'
       end as shift,
       count(Transactions_id) as number_of_order
       from retails_sales
       group by shift
       order by number_of_order desc;