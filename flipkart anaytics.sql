use flipkart_analytics;
select * from brands;

USE flipkart_analytics;

-- =====================================================
-- FLIPKART E-COMMERCE ANALYTICS PROJECT
-
-- ===============================================


-- Q1. What is the total revenue, total orders and units sold?

SELECT
    ROUND(SUM(line_total), 2) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_units_sold
FROM order_items;


-- Q2. Which are the top 10 best-selling products?

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_units_sold DESC
LIMIT 10;


-- Q3. Which product categories generate the highest revenue?

SELECT
    c.category,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY c.category
ORDER BY total_revenue DESC;


-- Q4. What is the monthly revenue trend?

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.line_total), 2) AS monthly_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY sales_month;


-- Q5. Which are the top 10 revenue-generating sellers?

SELECT
    s.seller_id,
    s.seller,
    s.seller_city,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM sellers s
JOIN products p
    ON s.seller_id = p.seller_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    s.seller_id,
    s.seller,
    s.seller_city
ORDER BY total_revenue DESC
LIMIT 10;


-- Q6. Which payment modes are most popular?

SELECT
    payment_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(amount), 2) AS total_payment
FROM payments
GROUP BY payment_mode
ORDER BY total_orders DESC;


-- Q7. What is the overall return rate?

SELECT
    COUNT(DISTINCT r.order_item_id) AS returned_items,
    COUNT(DISTINCT oi.order_item_id) AS total_items,
    ROUND(
        100.0 * COUNT(DISTINCT r.order_item_id)
        / NULLIF(COUNT(DISTINCT oi.order_item_id), 0),
        2
    ) AS return_rate_percent
FROM order_items oi
LEFT JOIN returns r
    ON oi.order_item_id = r.order_item_id;


-- Q8. What are the most common return reasons?

SELECT
    return_reason,
    COUNT(*) AS total_returns,
    ROUND(SUM(refund_amount), 2) AS total_refund
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;


-- Q9. Which states generate the highest revenue?

SELECT
    o.shipping_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.shipping_state
ORDER BY total_revenue DESC
LIMIT 10;


-- Q10. Who are the top 10 customers by spending?

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    c.state
ORDER BY total_spending DESC
LIMIT 10;


-- Q11. What is the order status distribution?

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- Q12. Which brands generate the highest revenue?

SELECT
    b.brand,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    SUM(oi.quantity) AS units_sold
FROM brands b
JOIN products p
    ON b.brand_id = p.brand_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY b.brand
ORDER BY total_revenue DESC;


-- Q13. Find customers who placed more than one order.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;


-- Q14. Rank sellers by revenue using a window function.

WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller,
        ROUND(SUM(oi.line_total), 2) AS total_revenue
    FROM sellers s
    JOIN products p
        ON s.seller_id = p.seller_id
    JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY s.seller_id, s.seller
)
SELECT
    seller_id,
    seller,
    total_revenue,
    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS seller_rank
FROM seller_revenue
ORDER BY seller_rank;


-- Q15. Find products with low available stock.

SELECT
    product_id,
    product_name,
    stock_available,
    units_sold,
    rating
FROM products
WHERE stock_available < 20
ORDER BY stock_available ASC;


-- =====================================================
-- BONUS: CREATE BUSINESS ANALYTICS VIEWS
-- =====================================================


-- View 1: Monthly Sales Performance

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    SUM(oi.quantity) AS total_units_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY sales_month;


-- View 2: Seller Performance

CREATE OR REPLACE VIEW vw_seller_performance AS
SELECT
    s.seller_id,
    s.seller,
    s.seller_city,
    COUNT(DISTINCT p.product_id) AS total_products,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    COUNT(DISTINCT oi.order_id) AS unique_orders
FROM sellers s
JOIN products p
    ON s.seller_id = p.seller_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    s.seller_id,
    s.seller,
    s.seller_city;


-- View 3: Product Performance

CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    c.category,
    b.brand,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.line_total), 2) AS total_revenue,
    p.rating
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
JOIN brands b
    ON p.brand_id = b.brand_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name,
    c.category,
    b.brand,
    p.rating;


-- View 4: Customer Performance

CREATE OR REPLACE VIEW vw_customer_performance AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    c.customer_segment,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.line_total), 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    c.customer_segment;


-- Check the views

SELECT * FROM vw_monthly_sales;
SELECT * FROM vw_seller_performance;
SELECT * FROM vw_product_performance;
SELECT * FROM vw_customer_performance;
