USE CoffeeShopDB;
GO

CREATE VIEW vw_coffee_sales AS
SELECT 
    transaction_id,
    TRY_CAST(transaction_date AS DATE) AS sales_date,
    DATENAME(MONTH, TRY_CAST(transaction_date AS DATE)) AS sales_month,
    MONTH(TRY_CAST(transaction_date AS DATE)) AS month_num,
    DATENAME(WEEKDAY, TRY_CAST(transaction_date AS DATE)) AS day_of_week,
    DATEPART(HOUR, TRY_CAST(transaction_time AS TIME)) AS sales_hour,
    store_id,
    store_location,
    product_id,
    product_category,
    product_type,
    product_detail,
    transaction_qty,
    unit_price,
    CAST(transaction_qty * unit_price AS DECIMAL(10, 2)) AS total_revenue
FROM coffee_shop_sales
WHERE transaction_qty > 0 AND unit_price > 0;
GO

