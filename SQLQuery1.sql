select * from pizza_sales
select SUM(total_price) as Total_Revenue from pizza_sales
select SUM(total_price)/count(DISTINCT order_id) as Average_order_Value from pizza_sales
select SUM(quantity) as Total_pizza_Sold from pizza_sales
select count(DISTINCT order_id) as Total_orders from pizza_sales
select cast(CAST(sum(quantity)as decimal(10,2)) / Cast(count(DISTINCT order_id) as decimal(10,2)) as decimal(10,2) ) as Avg_piz_per_ordr from pizza_sales
select DATENAME(DW,order_date)as order_day,
COUNT(distinct order_id) as Total_orders from pizza_sales
group by DATENAME(DW,order_date) 
select DATENAME(MONTH,order_date)as Months_name,
COUNT(distinct order_id) as Total_orders from pizza_sales
group by DATENAME(MONTH,order_date) 
order by Total_orders desc 
select pizza_category,sum(total_price) from pizza_sales
group by pizza_category
select pizza_category,sum(total_price) as total_sales ,sum(total_price)*100/(select sum(total_price) from pizza_sales ) as PCT from pizza_sales
group by pizza_category  
select pizza_size,sum(total_price) as total_sales ,cast(sum(total_price)*100/(select sum(total_price) from pizza_sales where DATEPART(quarter ,order_date)=1) as decimal(10,2)) as PCT from pizza_sales
where DATEPART(quarter ,order_date)=1
group by pizza_size
order by PCT desc
select pizza_category,sum(quantity) as total_quantity from pizza_sales
group by pizza_category
select pizza_category,sum(quantity) as total_quantity_sold from pizza_sales
where MONTH(order_date)=4
group by pizza_category
order by total_quantity_sold desc
select top 5 pizza_name ,sum(total_price)as Total_revenue from pizza_sales
group by pizza_name
order by Total_revenue desc
select top 5 pizza_name ,sum(total_price)as Total_revenue from pizza_sales
group by pizza_name
order by Total_revenue
select top 5 pizza_name ,sum(quantity)as Total_quantity from pizza_sales
group by pizza_name
order by Total_quantity desc
select top 5 pizza_name ,sum(quantity)as Total_quantity from pizza_sales
group by pizza_name
order by Total_quantity
select top 5 pizza_name ,sum(distinct order_id )as Total_orders from pizza_sales
group by pizza_name
order by Total_orders desc
select top 5 pizza_name ,sum(distinct order_id )as Total_orders from pizza_sales
group by pizza_name
order by Total_orders