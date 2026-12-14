SELECT * FROM pizzasales.pizza_sales;
Select count(*) from pizza_sales;
#Total Revenue
Select Sum(total_price) As Total_Revenue
from pizza_sales;

#Average Oreder Value
Select Sum(total_price)/Count(Distinct order_id) As Avg_Order_Value
from pizza_sales;

#Total Pizza Sold
Select Sum(quantity) As Total_Pizza_Sold 
from pizza_sales;

#Total Orders
Select count(distinct order_id) As Total_Orders
from pizza_sales;

#Average Pizza/Order
Select Sum(quantity)/Count(distinct order_id) As Avg_Pizzas_per_Order
from pizza_sales;

#Daily Trend of total orders
Select date_format(STR_to_date(order_date,'%d-%m-%Y'), '%W') AS order_day,
Count(distinct order_id) As total_orders
from pizza_sales
group by 
date_format(STR_to_date(order_date,'%d-%m-%Y'), '%W');

#Monthly Trend for Orders
Select date_format(STR_to_date(order_date,'%d-%m-%Y'), '%M') AS order_day,
Count(distinct order_id) As total_orders
from pizza_sales
group by 
date_format(STR_to_date(order_date,'%d-%m-%Y'), '%M')
Order By total_orders Desc;
 
 # % of Sales by Pizza Category
Select pizza_size,sum(total_price) As Total_Sales, 
sum(total_price) * 100 / (Select sum(total_price) from pizza_sales) AS PCT
from pizza_sales 
Where month(str_to_date(order_date, '%d-%m-%Y')) = 1
group by pizza_size
order by PCT desc;

#Top 5 Pizza By revenue
Select pizza_name, Sum(total_price) As Total_Revenue From pizza_sales
group by pizza_name
order by Total_Revenue Desc
limit 5;

#Top 5 Pizza By Quantity
Select pizza_name, Sum(quantity) As Total_Quantity From pizza_sales
group by pizza_name
order by Total_Quantity Desc
limit 5;


