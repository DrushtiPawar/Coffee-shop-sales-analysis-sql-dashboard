WITH monthly_sales AS (
    SELECT 
        month_num,
        sales_month,
        SUM(total_revenue) AS revenue
    FROM vw_coffee_sales
    GROUP BY month_num, sales_month
)
SELECT 
    sales_month,
    revenue,
    LAG(revenue) OVER (ORDER BY month_num) AS prev_month_revenue,
    CAST(((revenue - LAG(revenue) OVER (ORDER BY month_num)) / 
         NULLIF(LAG(revenue) OVER (ORDER BY month_num), 0)) * 100 AS DECIMAL(10, 2)) AS mom_growth_pct
FROM monthly_sales
ORDER BY month_num;
