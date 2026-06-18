CREATE TABLE customer_transactions (
    customer_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    item_purchased VARCHAR(50),
    category VARCHAR(50),
    purchase_amount_usd DECIMAL(10, 2),
    location VARCHAR(50),
    size VARCHAR(10),
    color VARCHAR(50),
    season VARCHAR(20),
    review_rating DECIMAL(3, 1),
    subscription_status VARCHAR(5),
    shipping_type VARCHAR(50),
    discount_applied VARCHAR(5),
    promo_code_used VARCHAR(5),
    previous_purchases INT,
    payment_method VARCHAR(50),
    frequency_of_purchases VARCHAR(50)
);

--  Category Performance and Loyalty Value
SELECT 
    category,
    COUNT(DISTINCT customer_id) AS total_unique_customers,
    SUM(purchase_amount_usd) AS total_revenue,
    AVG(purchase_amount_usd) AS avg_order_value,
    AVG(previous_purchases) AS avg_historical_touchpoints,
    AVG(review_rating) AS average_satisfaction
FROM 
    customer_transactions
GROUP BY 
    category
ORDER BY 
    total_revenue DESC;

--- RFM Framework

WITH Customer_Metrics AS (
    SELECT 
        customer_id,
        purchase_amount_usd AS monetary_value,
        previous_purchases AS purchase_frequency,
        review_rating
    FROM 
        customer_transactions
),
RFM_Scores AS (
    SELECT 
        customer_id,
        monetary_value,
        purchase_frequency,
        NTILE(4) OVER (ORDER BY purchase_frequency ASC) AS frequency_score,
        NTILE(4) OVER (ORDER BY monetary_value ASC) AS monetary_score
    FROM 
        Customer_Metrics
)
SELECT 
    customer_id,
    purchase_frequency,
    monetary_value,
    frequency_score,
    monetary_score,
    CASE 
        WHEN frequency_score >= 3 AND monetary_score >= 3 THEN 'Champions / Power Users'
        WHEN frequency_score >= 3 AND monetary_score < 3 THEN 'Loyal High-Volume Value Seekers'
        WHEN frequency_score < 3 AND monetary_score >= 3 THEN 'High-Value At Risk'
        ELSE 'Hibernating / Low Value'
    END AS customer_segment
FROM 
    RFM_Scores;

-- Evaluating Retention Levers: Subscriptions vs. Guest Purchases
SELECT 
    subscription_status,
    COUNT(customer_id) AS customer_count,
    AVG(previous_purchases) AS avg_lifetime_purchases,
    SUM(purchase_amount_usd) AS total_revenue,
    AVG(review_rating) AS user_satisfaction
FROM 
    customer_transactions
GROUP BY 
    subscription_status;

SELECT 
    promo_code_used,
    COUNT(customer_id) AS purchase_count,
    AVG(purchase_amount_usd) AS avg_spent,
    AVG(previous_purchases) AS historical_engagement_count
FROM 
    customer_transactions
GROUP BY 
    promo_code_used;