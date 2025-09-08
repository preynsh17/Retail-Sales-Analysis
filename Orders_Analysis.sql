USE master;

-- Create table for Orders data
CREATE TABLE orders (
    order_id       VARCHAR(50) PRIMARY KEY,
    order_date     DATE,
    ship_mode      VARCHAR(50),
    segment        VARCHAR(50),
    country        VARCHAR(50),
    city           VARCHAR(50),
    state          VARCHAR(50),
    postal_code    VARCHAR(20),
    region         VARCHAR(50),
    category       VARCHAR(50),
    sub_category   VARCHAR(50),
    product_id     VARCHAR(50),
    quantity       INT,
    discount       FLOAT,
    sale_price     FLOAT,
    profit         FLOAT
);

-- Preview data
SELECT TOP 10 *
FROM orders;

------------------------------------------------------------
-- 1. Top 10 revenue-generating products
------------------------------------------------------------
SELECT 
    product_id,
    SUM(sale_price) AS total_revenue
FROM orders
GROUP BY product_id
ORDER BY total_revenue DESC
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;

------------------------------------------------------------
-- 2. Top 5 best-selling products in each region
------------------------------------------------------------
WITH product_sales AS (
    SELECT 
        region,
        product_id,
        SUM(sale_price) AS total_revenue
    FROM orders
    GROUP BY region, product_id
)
SELECT region, product_id, total_revenue
FROM (
    SELECT 
        region,
        product_id,
        total_revenue,
        ROW_NUMBER() OVER (PARTITION BY region ORDER BY total_revenue DESC) AS rn
    FROM product_sales
) ranked
WHERE rn <= 5
ORDER BY region, rn;

------------------------------------------------------------
-- 3. Month-over-month sales comparison (2022 vs 2023)
------------------------------------------------------------
WITH monthly_sales AS (
    SELECT 
        YEAR(order_date)  AS order_year,
        MONTH(order_date) AS order_month,
        SUM(sale_price)   AS monthly_revenue
    FROM orders
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT 
    order_month,
    SUM(CASE WHEN order_year = 2022 THEN monthly_revenue ELSE 0 END) AS sales_2022,
    SUM(CASE WHEN order_year = 2023 THEN monthly_revenue ELSE 0 END) AS sales_2023
FROM monthly_sales
WHERE order_year IN (2022, 2023)
GROUP BY order_month
ORDER BY order_month;

------------------------------------------------------------
-- 4. For each category, month with highest sales
------------------------------------------------------------
WITH category_sales AS (
    SELECT 
        category,
        FORMAT(order_date, 'yyyyMM') AS year_month,
        SUM(sale_price) AS total_revenue
    FROM orders
    GROUP BY category, FORMAT(order_date, 'yyyyMM')
)
SELECT category, year_month, total_revenue
FROM (
    SELECT 
        category,
        year_month,
        total_revenue,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_revenue DESC) AS rn
    FROM category_sales
) ranked
WHERE rn = 1
ORDER BY category;

------------------------------------------------------------
-- 5. Sub-category with highest YoY growth (2022 → 2023)
------------------------------------------------------------
WITH yearly_sales AS (
    SELECT 
        sub_category,
        YEAR(order_date) AS order_year,
        SUM(sale_price) AS total_revenue
    FROM orders
    GROUP BY sub_category, YEAR(order_date)
),
growth_calc AS (
    SELECT 
        sub_category,
        SUM(CASE WHEN order_year = 2022 THEN total_revenue ELSE 0 END) AS sales_2022,
        SUM(CASE WHEN order_year = 2023 THEN total_revenue ELSE 0 END) AS sales_2023
    FROM yearly_sales
    GROUP BY sub_category
)
SELECT TOP 1 
    sub_category,
    sales_2022,
    sales_2023,
    (sales_2023 - sales_2022) AS revenue_growth
FROM growth_calc
ORDER BY revenue_growth DESC;

------------------------------------------------------------
-- 6. EXTRA (NEW): Region-wise profit margin analysis
------------------------------------------------------------
SELECT 
    region,
    SUM(profit) AS total_profit,
    SUM(sale_price) AS total_sales,
    ROUND(SUM(profit) / NULLIF(SUM(sale_price),0) * 100, 2) AS profit_margin_percent
FROM orders
GROUP BY region
ORDER BY profit_margin_percent DESC;

------------------------------------------------------------
-- 7. EXTRA (NEW): Average discount by category
------------------------------------------------------------
SELECT 
    category,
    ROUND(AVG(discount), 2) AS avg_discount
FROM orders
GROUP BY category
ORDER BY avg_discount DESC;
