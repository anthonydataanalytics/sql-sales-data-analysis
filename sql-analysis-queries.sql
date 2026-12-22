-- Top 10 profitable products
select product_name, sum(profit) total_profit
from clean_dataset
group by product_name
order by sum(profit) desc
limit 10;

-- Top 10 customers by sales
select customer_name, sum(sales) total_sales
from clean_dataset
group by customer_name
order by sum(sales) desc
limit 10;

-- Region-wise total sales
select region, sum(sales) total_sales
from clean_dataset
group by region
order by total_sales desc;

-- Category-wise average profit
select category, avg(profit) average_profit
from clean_dataset
group by category
order by average_profit desc;

-- Highest discount category
select category, round(avg(discount), 3) avg_discount
from clean_dataset
group by category
order by avg(discount) desc;

-- Orders with negative profit
select count(*) negative_profit
from clean_dataset
where profit < 0;

select order_id, order_date, product_name, sales, discount, profit
from clean_dataset
where profit < 0
order by profit asc;

-- Monthly Sales Trend
select date_format(order_date, "%Y-%m") sales_month, sum(sales) total_sales
from clean_dataset
group by date_format(order_date, '%Y-%m')
order by sales_month;

-- Market-wise revenue analysis
select market, sum(sales) total_revenue, sum(profit) total_profit
from clean_dataset
group by market
order by total_revenue desc;

-- Top-performing sub-category
select sub_category, sum(sales) total_sales, sum(profit) total_profit
from clean_dataset
group by sub_category
order by total_sales desc;

-- Ship mode usage analysis
select ship_mode, count(*) times_used
from clean_dataset
group by ship_mode
order by count(*) desc;
