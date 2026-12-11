-- 04: Product analysis
USE clysis;
GO

-- Top five products with the highest average review rating.
SELECT TOP 5
    item_purchased,
    ROUND(AVG(review_rating), 2) AS average_rating
FROM dbo.customers
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC;

-- Top five products with the highest percentage of purchases using discounts.
SELECT TOP 5
    item_purchased AS product,
    CAST(
        ROUND(
            100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END)
            / COUNT(*),
            2
        ) AS FLOAT
    ) AS discount_percentage
FROM dbo.customers
GROUP BY item_purchased
ORDER BY discount_percentage DESC;

-- Top three most purchased products within each category.
WITH item_counts AS (
    SELECT
        category,
        item_purchased,
        COUNT(customer_id) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY COUNT(customer_id) DESC
        ) AS item_rank
    FROM dbo.customers
    GROUP BY category, item_purchased
)
SELECT
    item_rank,
    category,
    item_purchased,
    total_orders
FROM item_counts
WHERE item_rank <= 3
ORDER BY category, item_rank;
