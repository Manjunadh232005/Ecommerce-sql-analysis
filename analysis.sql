-- E-commerce Sales and Customer Analysis
-- Tool: MySQL | Dataset: Olist (Kaggle)

-- 1. Select the database
use ecommerceanalytics;
-- 2. Check the loaded tables
show tables;
-- 3. Count total orders
select count(*) from orders;
-- 4. Add indexes to speed up joins
ALTER TABLE orders ADD INDEX (order_id(32)), ADD INDEX (customer_id(32));
ALTER TABLE customers ADD INDEX (customer_id(32));
ALTER TABLE order_items ADD INDEX (order_id(32)), ADD INDEX (product_id(32));
ALTER TABLE products ADD INDEX (product_id(32));
ALTER TABLE order_reviews ADD INDEX (order_id(32));
-- 5. Preview the orders data
SELECT * FROM orders LIMIT 10;
-- 6. Count orders by status
SELECT order_status, COUNT(*) AS total
FROM orders
GROUP BY order_status
ORDER BY total DESC;
-- 7. Find the date range of the data
SELECT MIN(order_purchase_timestamp), MAX(order_purchase_timestamp)
FROM orders;
-- 8. Q1: Which months had the highest revenue?
SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS mth,
       COUNT(DISTINCT o.order_id) AS orders_count,
       ROUND(SUM(i.price), 2) AS revenue
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY mth
ORDER BY revenue desc;
-- 9. Q2: How much did revenue grow each month?
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
         SUM(i.price) AS revenue
  FROM orders o
  JOIN order_items i ON i.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01'
    AND o.order_purchase_timestamp < '2018-09-01'
  GROUP BY order_month
)
SELECT order_month,
       ROUND(revenue, 2) AS revenue,
       ROUND(100 * (revenue / LAG(revenue) OVER (ORDER BY order_month) - 1), 1) AS growth_pct
FROM monthly
ORDER BY order_month;
-- 10. Q3: What are the top 3 categories in each state?
WITH sales AS (
  SELECT c.customer_state AS state,
         COALESCE(p.product_category_name, 'unknown') AS category,
         SUM(i.price) AS revenue
  FROM orders o
  JOIN customers c ON c.customer_id = o.customer_id
  JOIN order_items i ON i.order_id = o.order_id
  JOIN products p ON p.product_id = i.product_id
  WHERE o.order_status = 'delivered'
  GROUP BY state, category
),
ranked AS (
  SELECT state, category, ROUND(revenue, 2) AS revenue,
         RANK() OVER (PARTITION BY state ORDER BY revenue DESC) AS category_rank
  FROM sales
)
SELECT * FROM ranked
WHERE category_rank <= 3
ORDER BY state, category_rank;
-- 10b. Top 3 categories in São Paulo (SP)
-- Finding: bed_bath_table, health_beauty and watches_gifts lead in SP.
SELECT c.customer_state AS state,
       COALESCE(t.product_category_name_english, 'unknown') AS category,
       ROUND(SUM(i.price), 2) AS revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id = o.order_id
JOIN products p ON p.product_id = i.product_id
LEFT JOIN product_category_name_translation t
       ON t.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
  AND c.customer_state = 'SP'
GROUP BY state, category
ORDER BY revenue DESC
LIMIT 3;

-- 11. Q4: What percentage of customers order more than once?
WITH customer_orders AS (
  SELECT c.customer_unique_id,
         COUNT(*) AS orders_count
  FROM orders o
  JOIN customers c ON c.customer_id = o.customer_id
  WHERE o.order_status = 'delivered'
  GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS total_customers,
       SUM(orders_count > 1) AS repeat_customers,
       ROUND(100 * SUM(orders_count > 1) / COUNT(*), 2) AS repeat_pct
FROM customer_orders;

-- 12. Q5: Do late deliveries get lower review scores?
SELECT CASE
         WHEN DATE(o.order_delivered_customer_date) > DATE(o.order_estimated_delivery_date)
         THEN 'Late' ELSE 'On time'
       END AS delivery_status,
       COUNT(*) AS total_reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;
