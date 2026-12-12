-- Pizza sales analysis: every query from "PIZZA SALES SQL QUERIES.pdf", written to run as-is in DuckDB.
-- Load the data:
--   CREATE TABLE pizza_sales AS
--   SELECT * FROM read_csv_auto('pizza_sales.csv', dateformat = '%d-%m-%Y');
-- (The PDF uses T-SQL: TOP 5 and DATENAME. Here they are LIMIT 5, dayname() and monthname().)

-- A. KPIs
SELECT SUM(total_price)                                   AS total_revenue,
       SUM(total_price) / COUNT(DISTINCT order_id)        AS avg_order_value,
       SUM(quantity)                                      AS total_pizzas_sold,
       COUNT(DISTINCT order_id)                           AS total_orders,
       ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2) AS avg_pizzas_per_order
FROM pizza_sales;

-- B. Orders by day of week
SELECT dayname(order_date) AS order_day, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales GROUP BY 1 ORDER BY total_orders DESC;

-- C. Orders by month
SELECT monthname(order_date) AS month_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales GROUP BY 1 ORDER BY total_orders DESC;

-- D. Share of revenue by category
SELECT pizza_category,
       ROUND(SUM(total_price), 2) AS total_revenue,
       ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS pct
FROM pizza_sales GROUP BY 1 ORDER BY pct DESC;

-- E. Share of revenue by size
SELECT pizza_size,
       ROUND(SUM(total_price), 2) AS total_revenue,
       ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS pct
FROM pizza_sales GROUP BY 1 ORDER BY pct DESC;

-- F. Pizzas sold by category in February
SELECT pizza_category, SUM(quantity) AS total_quantity_sold
FROM pizza_sales WHERE month(order_date) = 2
GROUP BY 1 ORDER BY total_quantity_sold DESC;

-- G / H. Top and bottom 5 pizzas by revenue
SELECT pizza_name, SUM(total_price) AS total_revenue FROM pizza_sales GROUP BY 1 ORDER BY total_revenue DESC LIMIT 5;
SELECT pizza_name, SUM(total_price) AS total_revenue FROM pizza_sales GROUP BY 1 ORDER BY total_revenue ASC  LIMIT 5;

-- I / J. Top and bottom 5 pizzas by quantity
SELECT pizza_name, SUM(quantity) AS total_pizzas_sold FROM pizza_sales GROUP BY 1 ORDER BY total_pizzas_sold DESC LIMIT 5;
SELECT pizza_name, SUM(quantity) AS total_pizzas_sold FROM pizza_sales GROUP BY 1 ORDER BY total_pizzas_sold ASC  LIMIT 5;

-- K / L. Top and bottom 5 pizzas by number of orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales GROUP BY 1 ORDER BY total_orders DESC LIMIT 5;
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders FROM pizza_sales GROUP BY 1 ORDER BY total_orders ASC  LIMIT 5;

-- Filter any of the above with WHERE, for example:
SELECT pizza_name, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales WHERE pizza_category = 'Classic'
GROUP BY 1 ORDER BY total_orders ASC LIMIT 5;

-- Extra: orders by hour of day
SELECT hour(order_time) AS order_hour, COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales GROUP BY 1 ORDER BY order_hour;

-- Extra: average price per pizza by category
SELECT pizza_category, COUNT(DISTINCT pizza_name) AS varieties,
       ROUND(SUM(total_price) / SUM(quantity), 2) AS avg_price_per_pizza
FROM pizza_sales GROUP BY 1 ORDER BY avg_price_per_pizza DESC;
