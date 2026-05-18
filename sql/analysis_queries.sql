CREATE TABLE sales(
    ship_mode VARCHAR(50),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code INT,
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    sales FLOAT,
    quantity INT,
    discount FLOAT,
    profit FLOAT
);

SELECT *
FROM sales
LIMIT 5;

SELECT COUNT(*)
FROM sales;

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        ((SUM(profit) / SUM(sales)) * 100)::numeric,
        2
    ) AS profit_margin
FROM sales
GROUP BY category
ORDER BY profit_margin;

SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY sub_category
ORDER BY total_profit;

SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        ((SUM(profit) / SUM(sales)) * 100)::numeric,
        2
    ) AS profit_margin
FROM sales
GROUP BY region
ORDER BY profit_margin;

SELECT
    discount,
    ROUND(AVG(profit)::numeric,2) AS avg_profit,
    COUNT(*) AS total_orders
FROM sales
GROUP BY discount
ORDER BY discount;

SELECT
    region,
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales
GROUP BY region, category
ORDER BY total_profit;