CREATE table retail_sales( 
transactions_id int primary key,
sale_date date,
sale_time time,
customer_id int,
gender varchar(25),
age  int,
category varchar(25),
quantiy  int, 
price_per_unit float,
cogs float,
total_sale float
);
select * from retail_sales
limit(10)
select count(*) from retail_sales
-- checking null values
SELECT * FROM retail_sales
WHERE
transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR
gender IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL 
-- deleting null values
delete FROM retail_sales
WHERE
transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR
gender IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL 
-- how many unique customer we have?
select count( distinct customer_id) as og_cus from retail_sales
-- how many unique category we have?
select count(distinct category)  from retail_sales
select distinct category  from retail_sales

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022.
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year.
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales.
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example: Morning <12, Afternoon Between 12 & 17, Evening >17).
select * from retail_sales
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'
select * from retail_sales
where sale_date = '2022-11-05'
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than =4
-- in the month of Nov-2022.
select * from retail_sales
where category = 'Clothing' 
and to_char(sale_date,'yyyy-mm') = '2022-11'
and quantiy >= 4;
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum("total_sale") as net_sale from retail_sales
group by category
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select category, avg("age") as avr_sale from retail_sales
	where category = 'Beauty'
group by category
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales
where total_sale > 1000
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select 
gender,
count(transactions_id),
category  from retail_sales
group by category, gender

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year.
SELECT 
    EXTRACT(YEAR FROM sale_date) AS sale_year,
    EXTRACT(MONTH FROM sale_date) AS sale_month,
    AVG(total_sale) AS avg_sale
FROM retail_sales
GROUP BY EXTRACT(YEAR FROM sale_date), EXTRACT(MONTH FROM sale_date)
ORDER BY 1,2 desc;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales.
SELECT 
    customer_id,
	sum(total_sale) AS highest
FROM retail_sales
GROUP BY customer_id
ORDER BY 2 desc
limit 5

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT  
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;

-- Q.10 Write a SQL query to create each shift and number of orders (Example: Morning <12, Afternoon Between 12 & 17, Evening >17).
SELECT 
    shift,
    COUNT(*) AS number_of_orders
FROM(SELECT * ,
    CASE         
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        else'Evening'
    END AS shift from retail_sales)
retail_sales
group by shift;
