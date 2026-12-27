-- Store Performance
SELECT 
    store_location,
    COUNT(DISTINCT transaction_id) AS orders,
    SUM(total_revenue) AS total_revenue
FROM vw_coffee_sales
GROUP BY store_location
ORDER BY total_revenue DESC;

-- Category Performance
SELECT 
    product_category,
    SUM(transaction_qty) AS units_sold,
    SUM(total_revenue) AS total_revenue
FROM vw_coffee_sales
GROUP BY product_category
ORDER BY total_revenue DESC;
