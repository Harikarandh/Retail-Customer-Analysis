create database project_cus_analysis;
-- drop database project_cus_analysis;
use project_cus_analysis;
show tables;

select * from cleaned_customers_analysis limit 3900;

select * from cleaned_customers_analysis;

# USING AGGREGATE FUNCTIONS.
# OVERALL BUSINESS PERFORMANCE:

select count(*) as total_customers from  cleaned_customers_analysis;

select sum(`Purchase_Amount_(USD)`) as total_revenue from cleaned_customers_analysis;

select avg(`Purchase_Amount_(USD)`) as total_revenue_average from cleaned_customers_analysis;

select max(`Purchase_Amount_(USD)`) as highest_purchase from cleaned_customers_analysis;

select min(`Purchase_Amount_(USD)`) as lowest_purchase from cleaned_customers_analysis;

# FILTERING AND SORTING:

# CUSTOMER ANALYSIS:

select Gender, count(*) as total_customers,
sum(`Purchase_Amount_(USD)`) as total_spending,
avg(`Purchase_Amount_(USD)`) as average_spending 
from cleaned_customers_analysis group by Gender;

# PRODUCT ANALYSIS:

select Category, count(*) as total_purchases,
sum(`Purchase_Amount_(USD)`) as total_revenue
from cleaned_customers_analysis
group by Category order by total_revenue desc;

select Item_purchased,count(*) as total_item_purchased
from cleaned_customers_analysis group by Item_purchased 
order by total_item_purchased limit 10;

# PAYMENT METHOD ANALYSIS:

select Payment_Method,count(*) as total_transactions,
sum(`Purchase_Amount_(USD)`) as total_revenue
from cleaned_customers_analysis group by Payment_Method order by total_transactions desc;

# MARKETTING ANALYSIS:

select Promo_Code_Used, count(*) as total_customers,
avg (`Purchase_Amount_(USD)`) as average_spending
from cleaned_customers_analysis group by Promo_Code_Used order by total_customers desc;

# DISCOUNT ANALYSIS:

select Discount_Applied, count(*) as total_purchases,
avg(`Purchase_Amount_(USD)`) as average_spendings 
from cleaned_customers_analysis group by Discount_Applied;

# SEASONAL ANALYSIS:

select Season, count(*) as total_purchases,
sum(`Purchase_Amount_(USD)`) as total_revenue
from cleaned_customers_analysis group by Season order by total_revenue desc;

# CUSTOMER SATISFATION ANALYSIS:

SELECT Shipping_Type,
AVG(Review_Rating) AS Average_Rating
FROM cleaned_customers_analysis GROUP BY Shipping_Type ORDER BY Average_Rating DESC;

-- 1.top 10 customers by purchase amount?

select Customer_id,Age,Gender,`Purchase_Amount_(USD)` as Purchase_Amount from cleaned_customers_analysis
order by Purchase_Amount desc limit 10;

-- 2.most popular product category?

select Category, count(*) as total_purchases from cleaned_customers_analysis group by Category order by total_purchases;

-- 3.average purchase amount by gender?

select Gender,count(*) as total_customers, avg(`Purchase_Amount_(USD)`) as average_purchase from cleaned_customers_analysis 
group by Gender;

-- 4.customers with a review rating above 4

SELECT Customer_id,Item_purchased,Category,Review_Rating
FROM cleaned_customers_analysis WHERE Review_Rating > 4 ORDER BY Review_Rating DESC; 

-- 5.highest revenue-generating season?

select season, sum(`Purchase_Amount_(USD)`) as total_revenue from cleaned_customers_analysis
group by season order by total_revenue desc;

-- 6. Compare subscribed and non-subscribed customers?

select Subscription_Status, count(*) as total_customers ,sum(`Purchase_Amount_(USD)`) as total_revenue,
avg(`Purchase_Amount_(USD)`) as average_purchase from cleaned_customers_analysis group by Subscription_Status;

 -- 7. top 5 payment methods by transaction count?
 
 select Payment_Method,count(*) as total_transactions from cleaned_customers_analysis group by Payment_Method
 order by total_transactions limit 10;
 
 -- 8.age groups using CASE WHEN ?
 
 select Customer_id,Age, case when age between 18 and 25 then "young adults"
							  when age between 26 and 35 then "adults"
                              when age between 36 and 45 then "middle age"
                              else "senior age"
                              end as age_group from cleaned_customers_analysis limit 3900;
                              
-- 9. products with more than 100 purchases?

SELECT Item_purchased,COUNT(*) AS Total_Purchases
FROM cleaned_customers_analysis GROUP BY Item_purchased
HAVING COUNT(*) > 100 ORDER BY Total_Purchases DESC;                               

-- 10.Rank products based on total purchase amount using a window function?

SELECT Item_purchased,
    SUM(`Purchase_Amount_(USD)`) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(`Purchase_Amount_(USD)`) DESC
    ) AS Product_Rank
FROM cleaned_customers_analysis GROUP BY Item_purchased; 







































































