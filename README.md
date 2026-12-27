# Flipkart E-Commerce Analytics

An end-to-end E-Commerce Analytics project built using **MySQL and Power BI** to analyze sales performance, customer behavior, product performance, seller performance, payment trends, and returns.

## 📊 Dashboard Preview

![Flipkart Analytics Dashboard](flipkart-analytics-dashboard.png)

## 🎯 Project Objectives

- Analyze overall sales and order performance.
- Identify top-performing products, categories, brands, and sellers.
- Understand customer segments and purchasing behavior.
- Analyze payment methods and order status.
- Evaluate product return rates and return reasons.
- Build an interactive Power BI dashboard for business insights.

## 🛠️ Tools & Technologies

- **MySQL 8** – Database management and SQL analysis
- **SQL** – Joins, CTEs, Subqueries, Window Functions, Aggregations
- **Power BI** – Dashboard development and data visualization
- **DAX** – KPI calculations and measures
- **CSV** – Dataset files

## 📁 Dataset Overview

This project contains 10 relational tables:

| Table Name | Description |
|---|---|
| categories | Product category details |
| brands | Brand information |
| sellers | Seller details and ratings |
| customers | Customer information and segments |
| products | Product details, pricing, stock and ratings |
| product_payment_modes | Available payment modes |
| orders | Order and shipping information |
| order_items | Products and quantities in orders |
| payments | Payment details and status |
| returns | Return details and refund information |

**Dataset size:**
- 10,000 Customers
- 80,000 Products
- 30,000 Orders
- 45,595 Order Items
- 2,694 Returns

## 🗄️ SQL Analysis

Performed business analysis using SQL to answer important questions:

1. Total Revenue, Orders and Units Sold
2. Top 10 Products by Revenue
3. Revenue by Product Category
4. Monthly Revenue Trends
5. Top Performing Sellers
6. Popular Payment Methods
7. Item Return Rate Analysis
8. Return Reasons and Refund Analysis
9. State-wise Revenue Analysis
10. Top Customers by Spending
11. Order Status Distribution
12. Brand-wise Revenue Analysis
13. Repeat Customer Analysis
14. Seller Ranking using DENSE_RANK()
15. Low Stock Product Analysis

### SQL Views Created

- `vw_monthly_sales`
- `vw_seller_performance`
- `vw_product_performance`
- `vw_customer_performance`

## 📈 Power BI Dashboard

The interactive dashboard includes the following sections:

### 1. Overview Dashboard
- Total Customers
- Total Orders
- Total Revenue
- Total Units Sold
- Return Rate
- Monthly Revenue Trend
- Revenue by Category
- Revenue by State
- Revenue by Customer Segment
- Payment Mode Analysis
- Order Status Analysis

### 2. Sales Analytics
- Monthly and yearly sales trends
- Category-wise revenue
- State-wise revenue
- Payment method analysis

### 3. Customer Analytics
- Customer segmentation
- Customer purchasing behavior
- Top customers
- Geographic distribution

### 4. Product Analytics
- Top-selling products
- Brand performance
- Category performance
- Product ratings and stock analysis

### 5. Seller Analytics
- Seller-wise revenue
- Seller performance ranking
- Product sales performance

### 6. Returns Analytics
- Return rate
- Return reasons
- Refund analysis

## 📌 Key Business Metrics

| KPI | Calculation |
|---|---|
| Total Revenue | SUM(order_items.line_total) |
| Total Orders | DISTINCTCOUNT(order_id) |
| Total Customers | DISTINCTCOUNT(customer_id) |
| Total Units Sold | SUM(order_items.quantity) |
| Item Return Rate | Returned Items / Total Sold Items |

## 🔗 Data Model

The project uses relational table relationships:

- Products → Categories
- Products → Brands
- Products → Sellers
- Orders → Customers
- Order Items → Orders
- Order Items → Products
- Payments → Orders
- Returns → Order Items
- Product Payment Modes → Products

## 💡 Key Learning Outcomes

- Database design and relational data modeling
- SQL querying and business analysis
- Data aggregation and transformation
- CTEs and Window Functions
- Power BI data modeling
- DAX measures and KPI development
- Interactive dashboard development
- Business intelligence and data storytelling

## 🚀 Project Workflow

1. Dataset preparation and cleaning
2. Database creation in MySQL
3. CSV data import
4. SQL queries and business analysis
5. Creation of reusable SQL views
6. MySQL connection with Power BI
7. Data modeling and DAX calculations
8. Dashboard development and visualization

## ⚠️ Disclaimer

This project uses a **synthetic practice dataset** created for educational and portfolio purposes. It does not contain actual internal Flipkart business data and is not affiliated with or endorsed by Flipkart.

---

**Developed as a Data Analytics Portfolio Project using MySQL and Power BI.**
