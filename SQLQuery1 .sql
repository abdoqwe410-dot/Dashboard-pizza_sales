
--1.	ما إجمالي الإيرادات الكلية من جميع المبيعات؟
--•	Total Revenue
create view Total_Revenue1 as 
select sum(total_price) as Total_Revenue from pizza_sales

--2.	ما أكثر أنواع البيتزا مبيعًا من حيث عدد الطلبات؟
create view pizza_name_by_total_order2 as 
select pizza_name,COUNT( distinct order_id) as total_orders from pizza_sales
group by pizza_name

--3.	ما أقل أنواع البيتزا مبيعًا؟
create view total_sales_by_pizza_name3 as 
select  pizza_name,sum(total_price)as total_Revrnue 
from pizza_sales
group by pizza_name

--4.	ما الفئة (Category) التي حققت أعلى إيرادات؟
create view total_Revrnue_by_category4 as 
select  pizza_category,sum(total_price)as total_Revrnue 
from pizza_sales
group by pizza_category

--5.	ما الحجم (Size) الأكثر طلبًا؟
create view total_order_by_pizza_size5 as 
select pizza_size,count(distinct order_id)as total_order
from pizza_sales
group by pizza_size

--6.	ما الحجم الذي حقق أعلى Revenue؟
create view pizza_size_by_Total_Revenue6 as
select pizza_size,SUM(total_price)as Total_Revenue
from pizza_sales
group by pizza_size

--7.	ما متوسط قيمة الطلب الواحد؟
create view AVO7 AS
select SUM(total_price)*1.0/count(distinct order_id) as AOV
from pizza_sales

--8.	ما أكثر الأيام تحقيقًا للمبيعات؟
--9.	ما أقل الأيام تحقيقًا للمبيعات؟
create view Total_Revenue_by_day_Name89 as 
select DateName(weekday,order_Date)as day_name,
sum(total_price)as Total_Revenue 
from pizza_sales
group by DATENAME(weekday,order_Date)

--10.	ما أكثر ساعات اليوم نشاطًا في الطلبات؟
create view hour_by_total_order10 as
SELECT 
DATEPART(HOUR, order_time) AS order_hour,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR, order_time)

--11.	ما أنواع البيتزا التي سعرها أعلى من متوسط الأسعار؟
create view high_pizza_name11 as
SELECT DISTINCT
pizza_name,
unit_price
FROM pizza_sales
WHERE unit_price > (
SELECT AVG(unit_price)
FROM pizza_sales)



--12.	ما الطلبات التي تجاوزت متوسط قيمة الطلبات؟
create view high_orderid_by_total_revenue12 as
select order_id,total_price
from pizza_sales
where total_price>(select avg(total_price)from pizza_sales)





--13.	ما الفئات التي تجاوزت مبيعاتها 5000؟
create view high_category13 as
SELECT 
    pizza_category,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_category
HAVING SUM(total_price) > 5000

-- 14 اكثر شهور السنة تحقيقا للمبيعات 
create view total_revenue_by_month14 as
select dateName(month,order_Date)as month_name,
sum(total_price)as Total_Revenue from pizza_sales
group by dateName(month,order_Date)

--15.	ما نسبة مساهمة كل Category في إجمالي الإيرادات؟
create view pizza_category_percentage15 as 
SELECT 
    pizza_category,
    SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER() AS contribution_percentage
FROM pizza_sales
GROUP BY pizza_category

--16.	ما أكثر أنواع البيتزا التي تحتوي على Chicken طلبًا؟
create view pizza_name_by_chicken16 as
SELECT 
    pizza_name,
    SUM(quantity) AS total_quantity
FROM pizza_sales
WHERE pizza_ingredients LIKE '%Chicken%'
GROUP BY pizza_name

--17.	ما متوسط عدد القطع المباعة لكل Order؟
create view avg_order_size17 as 
SELECT 
    SUM(quantity) * 1.0 / COUNT(DISTINCT order_id) AS avg_order_size
FROM pizza_sales;

--18.	ما عدد الطلبات لكل يوم من أيام الأسبوع؟
create view count_orderid_by_dayname18 as 
select datename(weekday,order_Date)as day_name,count(Distinct order_id)as order_count
from pizza_sales
group by datename(weekday,order_date)

--19.	ما أعلى 5 أنواع بيتزا من حيث الإيرادات؟
--20.	ما أقل 5 أنواع بيتزا من حيث الإيرادات؟
create view pizza_name_by_total_revenue1920 as
SELECT
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name

--•	Total Quantity Sold
create view Total_Quantity_Sold as 
select SUM(quantity) as Total_Quantity from pizza_sales

