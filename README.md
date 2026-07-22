# 🍕 Pizza Sales Analysis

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
3. **SQL Analysis** — Wrote queries to calculate KPIs and uncover trends (see [`PIZZA_SALES_SQL_QUERIES.pdf`](./PIZZA_SALES_SQL_QUERIES.pdf)).
4. **Dashboard Design** — Built KPI cards, trend charts, and category/size breakdowns in Power BI using DAX measures.
5. **Insights & Reporting** — Summarized findings into a final report (see [`Pizza_Sales_REPorT.pdf`](./Pizza_Sales_REPorT.pdf)).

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

Sample queries from [`PIZZA_SALES_SQL_QUERIES.pdf`](./PIZZA_SALES_SQL_QUERIES.pdf):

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

Additional queries cover daily/monthly order trends, sales split by pizza size, and top/bottom 5 pizzas by revenue, quantity, and order count. The full list — including filterable versions using `WHERE pizza_category = '...'` — is in the SQL PDF.

## 📈 Power BI Dashboard

The interactive report (`Pizza_Sales_Report.pbix`) includes:

- KPI cards for revenue, orders, pizzas sold, and average order value
- Daily and monthly order trend charts
- Revenue breakdown by pizza category and size
- Top 5 / Bottom 5 pizzas by revenue, quantity, and orders

> Open `Pizza_Sales_Report.pbix` in Power BI Desktop to explore the dashboard interactively.

## 💡 Key Insights

- **Classic** and **Supreme** categories generate the highest revenue share, while **Large** pizzas are the top-selling size.
- **The Thai Chicken Pizza**, **The Barbecue Chicken Pizza**, and **The California Chicken Pizza** are the top 3 revenue-generating pizzas.
- Order volume peaks on **Fridays and Saturdays**, indicating weekend demand spikes.
- **Chicken-category** pizzas, while fewer in variety, punch above their weight in average revenue per pizza.

## 📁 Repository Structure

```
├── pizza_sales.csv                  # Raw transactional dataset
├── PIZZA_SALES_SQL_QUERIES.pdf      # SQL queries used for KPI & trend analysis
├── Pizza_Sales_REPorT.pdf           # Final written analysis report
├── Pizza_Sales_Report.pbix          # Power BI dashboard file
└── README.md                        # Project documentation
```

## 🚀 How to Use

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/pizza-sales-analysis.git
   ```
2. Open `Pizza_Sales_Report.pbix` in **Power BI Desktop** to view the dashboard.
3. Load `pizza_sales.csv` into your SQL environment of choice to run the queries in `PIZZA_SALES_SQL_QUERIES.pdf`.
4. Review `Pizza_Sales_REPorT.pdf` for the full written analysis and insights.

## 👤 Author

**[Your Name]**
📧 your.email@example.com · 🔗 [LinkedIn](#) · 🔗 [Portfolio](#)

---

⭐ If you found this project useful, consider giving it a star!
