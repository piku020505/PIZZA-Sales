# 🍕 Pizza Sales Analysis

[![PIZZA, with a pepperoni slice as the last A](images/cover-2027.jpg)](https://piku020505.github.io/PIZZA-Sales/)

**Live dashboard:** [piku020505.github.io/PIZZA-Sales](https://piku020505.github.io/PIZZA-Sales/) shows which hours sell the most pizza on each day of the week. The full dashboard built from `pizza_sales.csv` is at [/previous.html](https://piku020505.github.io/PIZZA-Sales/previous.html).

An end-to-end data analysis project that explores a year of pizza sales transactions using **SQL** for data querying and **Power BI** for interactive dashboarding. The project uncovers revenue trends, customer ordering behavior, and top/bottom performing products to support data-driven decisions for the business.

![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=flat&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat&logo=mysql&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-217346?style=flat)
![Status](https://img.shields.io/badge/status-complete-brightgreen)

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Objective](#-objective)
- [Dataset](#-dataset)
- [Tools Used](#-tools-used)
- [Project Workflow](#-project-workflow)
- [Key Metrics (KPIs)](#-key-metrics-kpis)
- [SQL Analysis](#-sql-analysis)
- [Power BI Dashboard](#-power-bi-dashboard)
- [Key Insights](#-key-insights)
- [Repository Structure](#-repository-structure)
- [How to Use](#-how-to-use)
- [Author](#-author)

---

## 📖 Overview

This project analyzes a full year (2015) of transactional pizza order data — **21,350 orders**, **49,574 pizzas sold**, and **$817,860** in total revenue — to understand what's driving sales, which products perform best, and how demand changes over time.

The workflow moves from raw CSV data → SQL exploration → DAX measures → an interactive Power BI report.

## 🎯 Objective

- Analyze pizza sales data to identify trends in orders, revenue, and customer preferences.
- Determine best- and worst-performing pizzas by revenue, quantity, and order count.
- Understand how sales vary by day of week, month, pizza category, and pizza size.
- Build an interactive Power BI dashboard to visualize KPIs and support business decisions.

## 🗂 Dataset

The dataset (`pizza_sales.csv`) contains **48,620 rows** and **12 columns** of order-level detail:

| Column | Description |
|---|---|
| `pizza_id` | Unique ID for each pizza line item |
| `order_id` | Unique ID for each customer order |
| `pizza_name_id` | Short code identifying the pizza variant |
| `quantity` | Number of that pizza ordered |
| `order_date` | Date the order was placed |
| `order_time` | Time the order was placed |
| `unit_price` | Price per pizza |
| `total_price` | `quantity × unit_price` |
| `pizza_size` | S, M, L, XL, XXL |
| `pizza_category` | Classic, Chicken, Supreme, Veggie |
| `pizza_ingredients` | Ingredients used in the pizza |
| `pizza_name` | Full pizza name |

## 🛠 Tools Used

- **SQL (T-SQL)** — data querying and KPI calculation
- **Power BI** — data modeling (DAX) and dashboard visualization
- **Excel/CSV** — raw data source

## 🔄 Project Workflow

1. **Data Collection** — Sourced raw order-level pizza sales data for the year 2015.
2. **Data Cleaning & Preparation** — Checked data types, handled duplicates/nulls, and standardized date/time fields.
3. **SQL Analysis** — Wrote queries to calculate KPIs and uncover trends (see [`sql/pizza_sales_queries.sql`](sql/pizza_sales_queries.sql), or the original [PDF](PIZZA%20SALES%20SQL%20QUERIES.pdf)).
4. **Dashboard Design** — Built KPI cards, trend charts, and category/size breakdowns in Power BI using DAX measures.
5. **Insights & Reporting** — Summarized findings into a final report (see [`Pizza Sales REPorT.pdf`](Pizza%20Sales%20REPorT.pdf)).

## 📊 Key Metrics (KPIs)

| KPI | Value |
|---|---|
| Total Revenue | **$817,860.05** |
| Total Orders | **21,350** |
| Total Pizzas Sold | **49,574** |
| Average Order Value | **$38.31** |
| Average Pizzas per Order | **~2.32** |

DAX measures used in Power BI:

```dax
Total Revenue = SUM(pizza_sales[total_price])
Total Orders = DISTINCTCOUNT(pizza_sales[order_id])
Total Pizza Sold = SUM(pizza_sales[quantity])
Avg Order Value = [Total Revenue] / [Total Orders]
Avg Pizzas per Order = [Total Pizza Sold] / [Total Orders]
order day = UPPER(LEFT(pizza_sales[Day Name], 3))
order month = UPPER(LEFT(pizza_sales[Month Name], 3))
```

## 🧮 SQL Analysis

Sample queries. All of them, ready to run in DuckDB, are in [`sql/pizza_sales_queries.sql`](sql/pizza_sales_queries.sql):

```sql
-- Total Revenue
SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales;

-- Average Order Value
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_order_Value
FROM pizza_sales;

-- % of Sales by Pizza Category
SELECT pizza_category,
       CAST(SUM(total_price) AS DECIMAL(10,2)) AS total_revenue,
       CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category;

-- Top 5 Pizzas by Revenue
SELECT TOP 5 pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC;
```

Additional queries cover daily/monthly order trends, sales split by pizza size, and top/bottom 5 pizzas by revenue, quantity, and order count. The full list, including filtered versions using `WHERE pizza_category = '...'`, is in the SQL file.

## 📈 Power BI Dashboard

![Dashboard page 1](PIZZA%20sales%20Dashboard/1.png)
![Dashboard page 2](PIZZA%20sales%20Dashboard/2.png)

The interactive report (`Pizza Sales Report.pbix`) includes:

- KPI cards for revenue, orders, pizzas sold, and average order value
- Daily and monthly order trend charts
- Revenue breakdown by pizza category and size
- Top 5 / Bottom 5 pizzas by revenue, quantity, and orders

> Open `Pizza Sales Report.pbix` in Power BI Desktop to explore the dashboard interactively.

## 💡 Key Insights

- **Classic** and **Supreme** categories generate the highest revenue share, while **Large** pizzas are the top-selling size.
- **The Thai Chicken Pizza**, **The Barbecue Chicken Pizza**, and **The California Chicken Pizza** are the top 3 revenue-generating pizzas.
- **Friday** is the busiest day (3,538 orders), followed by Thursday and Saturday. Sunday is the quietest (2,624).
- Orders peak at **lunch (12-1 pm)** and again in the **early evening (5-6 pm)**.
- **Chicken** pizzas have the fewest varieties (6) but the highest average price per pizza ($17.73, vs $14.78 for Classic).

## 📁 Repository Structure

```
├── pizza_sales.csv                  # Raw transactional dataset
├── sql/pizza_sales_queries.sql      # All queries, runnable in DuckDB
├── PIZZA SALES SQL QUERIES.pdf      # Original T-SQL queries
├── Pizza Sales REPorT.pdf           # Final written analysis report
├── Pizza Sales Report.pbix          # Power BI dashboard file
├── PIZZA sales Dashboard/           # Dashboard screenshots
└── README.md                        # Project documentation
```

## 🚀 How to Use

1. Clone the repository:
   ```bash
   git clone https://github.com/piku020505/PIZZA-Sales.git
   ```
2. Open `Pizza Sales Report.pbix` in **Power BI Desktop** to view the dashboard.
3. Run the queries in DuckDB: `duckdb -c "CREATE TABLE pizza_sales AS SELECT * FROM read_csv_auto('pizza_sales.csv', dateformat='%d-%m-%Y')"`, then the statements in `sql/pizza_sales_queries.sql`.
4. Review `Pizza Sales REPorT.pdf` for the full written analysis and insights.

