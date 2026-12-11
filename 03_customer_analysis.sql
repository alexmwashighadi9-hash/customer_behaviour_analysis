-- 03: Customer analysis
USE clysis;
GO

-- Customers who used a discount and spent more than the average purchase amount.
SELECT
    customer_id,
    purchase_amount
FROM dbo.customers
WHERE discount_applied = 'Yes'
  AND purchase_amount > (
      SELECT AVG(purchase_amount)
      FROM dbo.customers
  );

-- Compare average spend and total revenue between subscribers and non-subscribers.
SELECT
    subscription_status,
    COUNT(customer_id) AS customer_count,
    ROUND(AVG(purchase_amount), 2) AS average_spend,
    SUM(purchase_amount) AS total_revenue
FROM dbo.customers
GROUP BY subscription_status;

-- Segment customers into new, returning, and loyal groups.
-- This follows the thresholds in the original query:
-- 1 previous purchase = new; 2-10 = returning; more than 10 = loyal.
WITH customer_type AS (
    SELECT
        customer_id,
        previous_purchases,
        CASE
            WHEN previous_purchases = 1 THEN 'New'
            WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
            ELSE 'Loyal'
        END AS customer_segment
    FROM dbo.customers
)
SELECT
    customer_segment,
    COUNT(*) AS number_of_customers
FROM customer_type
GROUP BY customer_segment
ORDER BY number_of_customers DESC;

-- Check subscription status among customers with more than five previous purchases.
SELECT
    subscription_status,
    COUNT(customer_id) AS repeat_buyers
FROM dbo.customers
WHERE previous_purchases > 5
GROUP BY subscription_status;
