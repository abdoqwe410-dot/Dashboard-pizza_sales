
Pizza Sales Analytics Dashboard
Project Overview
An end-to-end data analysis project designed to uncover sales patterns, peak ordering times, and product performance for a pizza restaurant. By transforming raw transactional data via SQL and visualizing it in Power BI, this project provides actionable insights to optimize menu offerings, staffing, and marketing strategies.

Business Problem:Restaurant management needed clarity on:

When are the peak hours and busiest days for orders?
Which pizzas are driving the most revenue vs. which are underperforming?
How do category and size preferences impact overall sales?
Data Source:

Transactional pizza sales data (Over 49.5K orders)
Processed using SQL views and visualized in Power BI
Tools & Technologies
Tool	Purpose	Key Features Used
SQL	Data transformation & creating analytical views	CREATE VIEW, GROUP BY, Aggregate Functions (SUM, COUNT)
Power BI	Interactive dashboard & visualization	DAX, Line Charts, Bar Charts, Donut Charts
Excel	Initial data profiling & exploration	Data cleaning, formatting
Data Transformation (SQL)
To ensure clean and efficient reporting, the raw data was processed in SQL by creating modular views. These views act as a semantic layer, making it easy for Power BI to consume the data without complex calculations at the visualization level.

Key SQL Views Created:

-- 1. Calculating Total RevenueCREATE VIEW Total_Revenue ASSELECT SUM(total_price) AS Total_RevenueFROM pizza_sales;-- 2. Analyzing Orders by Hour (Peak Times)CREATE VIEW hour_by_total_order ASSELECT EXTRACT(HOUR FROM order_time) AS order_hour, COUNT(order_id) AS total_ordersFROM pizza_salesGROUP BY EXTRACT(HOUR FROM order_time)ORDER BY order_hour;-- 3. Identifying Top/Bottom Pizzas by OrdersCREATE VIEW pizza_name_by_total_order ASSELECT pizza_name, COUNT(order_id) AS total_ordersFROM pizza_salesGROUP BY pizza_nameORDER BY total_orders DESC;-- 4. Identifying High-Priced PizzasCREATE VIEW high_pizza_name ASSELECT pizza_name, unit_priceFROM pizza_salesGROUP BY pizza_name, unit_priceORDER BY unit_price DESC;

Dashboard Walkthrough
1. Home & Sales Trends
Pizza Sales Overview
Key Metrics: Total Revenue ($817.86K), Total Orders (49.57K), Average Order Value ($38.31).

Monthly Trend: Revenue peaks in July ($73K) and dips towards the end of the year.
Daily Trend: Fridays generate the highest revenue (~$0.14M), indicating weekend prep needs.
Hourly Trend: Orders peak heavily at 12 PM (2.5K orders) during lunch hours, with a smaller dinner peak around 6-7 PM.
2. Product Performance
Product Performance

Top 5 by Orders: The Classic Deluxe Pizza leads with 2,329 orders.
Bottom 5 by Orders: The Chicken Pesto Pizza is the least ordered (938 orders).
Pricing & Revenue: The Greek Pizza is the highest priced at $82, while bottom performers by revenue need promotional push or menu review.
3. Category & Size Analysis
Category &amp; Size
Visuals:

Category Split: Revenue is surprisingly balanced: Classic (26.9%), Supreme (25.5%), Veggie (23.7%), Chicken (24.0%).
Size Preference: Large (L) pizzas dominate both revenue ($0.38M) and orders (12.7K), followed by Medium and Small. XXL and XL sizes are rarely ordered.
Key Insights & Recommendations
1. Staffing and Operations Must Align with Lunch Rush
Finding: 12 PM (Noon) sees a massive spike in orders (2.5K) compared to any other time of day. Friday is the busiest day.
Action: Ensure maximum kitchen staff and delivery personnel are scheduled during the 11 AM - 1 PM window, especially on Fridays, to prevent bottlenecks and delayed deliveries.
2. Large Pizzas are the Cash Cow
Finding: Large (L) pizzas account for the vast majority of revenue ($0.38M). XL and XXL sizes are virtually non-existent in sales.
Action: Focus marketing and combo deals around Large pizzas. Consider phasing out XXL sizes to simplify operations, or run targeted "Family Size" promotions to see if XXL can gain traction.
3. Menu Optimization Needed for Low Performers
Finding: While category sales are balanced, specific pizzas like the Chicken Pesto and Brie Carre are at the bottom for both orders and revenue.
Action: Investigate why these are underperforming (e.g., poor taste, low visibility on menu). Consider replacing them with new flavors or promoting them heavily to test viability before removal.
