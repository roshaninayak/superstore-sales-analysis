-- Query 1: Overall business performance
SELECT 
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders;


-- Query 2: Sales and profit by region 
SELECT 
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY region
ORDER BY total_profit DESC;


-- Query 3: Sales and profit by  category
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_profit DESC;


-- Query 4: Loss Making Sub-Categories
SELECT 
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- Query 5: Top 10 Customers by Sales
SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- Query 6: Monthly Sales Trend
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM orders
GROUP BY year, month_number, month_name
ORDER BY year, month_number;


-- Query 7: Discount Impact on Profit
SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.20 THEN 'Low Discount (1-20%)'
        WHEN discount <= 0.40 THEN 'Medium Discount (21-40%)'
        ELSE 'High Discount (41%+)'
    END AS discount_category,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY discount_category
ORDER BY total_profit DESC;




-- Query 8: Top 5 and Bottom 5 States by Profit
SELECT state, total_sales, total_profit, category
FROM (
    SELECT 
        state,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        'Top 5' AS category
    FROM orders
    GROUP BY state
    ORDER BY total_profit DESC
    LIMIT 5
) AS top_states

UNION ALL

SELECT state, total_sales, total_profit, category
FROM (
    SELECT 
        state,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        'Bottom 5' AS category
    FROM orders
    GROUP BY state
    ORDER BY total_profit ASC
    LIMIT 5
) AS bottom_states;