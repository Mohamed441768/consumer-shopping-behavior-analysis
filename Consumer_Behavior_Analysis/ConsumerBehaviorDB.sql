-- Reference: overall average (the $59.76 line on every chart)
SELECT
    COUNT(*) AS total_customers,
    SUM("Purchase Amount (USD)") AS total_purchase_amount,
    ROUND(AVG("Purchase Amount (USD)")::NUMERIC, 4) AS overall_avg_purchase
FROM customer_shopping_behavior;

-- Q1 - Total and average purchase amount by gender
SELECT
    "Gender",
    COUNT(*) AS total_customers,
    SUM("Purchase Amount (USD)") AS total_purchase_amount,
    ROUND(AVG("Purchase Amount (USD)")::NUMERIC, 2) AS avg_purchase_amount
FROM customer_shopping_behavior
GROUP BY "Gender"
ORDER BY total_purchase_amount DESC;

-- Q2 - Average spending: discount vs no discount
SELECT
    "Discount Applied",
    COUNT(*) AS total_customers,
    SUM("Purchase Amount (USD)") AS total_purchase_amount,
    ROUND(AVG("Purchase Amount (USD)")::NUMERIC, 2) AS avg_purchase_amount
FROM customer_shopping_behavior
GROUP BY "Discount Applied"
ORDER BY "Discount Applied";

-- Q3 - Top 5 products by average review rating
SELECT
    "Item Purchased",
    ROUND(AVG("Review Rating")::NUMERIC, 2) AS avg_rating,
    COUNT(*) AS total_reviews
FROM customer_shopping_behavior
GROUP BY "Item Purchased"
ORDER BY avg_rating DESC, total_reviews DESC
LIMIT 5;

-- Q4 - Average purchase amount by shipping type
SELECT
    "Shipping Type",
    COUNT(*) AS customers,
    ROUND(AVG("Purchase Amount (USD)")::NUMERIC, 2) AS avg_purchase,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_customers
FROM customer_shopping_behavior
GROUP BY "Shipping Type"
ORDER BY avg_purchase DESC;

-- Q5 - Do subscribed customers spend more?
SELECT
    "Subscription Status",
    COUNT(*) AS total_customers,
    ROUND(AVG("Purchase Amount (USD)")::NUMERIC, 2) AS avg_purchase_amount,
    SUM("Purchase Amount (USD)") AS total_purchase_amount
FROM customer_shopping_behavior
GROUP BY "Subscription Status"
ORDER BY avg_purchase_amount DESC;

-- Q6 - Discount usage rate by product
SELECT
    "Item Purchased",
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE "Discount Applied" = 'Yes') AS discounted_records,
    ROUND(
        COUNT(*) FILTER (WHERE "Discount Applied" = 'Yes') * 100.0 / COUNT(*),2) AS discount_rate
FROM customer_shopping_behavior
GROUP BY "Item Purchased"
ORDER BY discount_rate DESC;

-- Q7 - Previous purchase segments using NTILE(3) on the distinct values
WITH counts AS (
    SELECT DISTINCT "Previous Purchases" AS pp
    FROM customer_shopping_behavior
),
buckets AS (
    SELECT pp, NTILE(3) OVER (ORDER BY pp) AS grp
    FROM counts
)
SELECT
    CASE b.grp WHEN 1 THEN 'Low' WHEN 2 THEN 'Medium' ELSE 'High' END AS segment,
    MIN(b.pp) AS min_prev,
    MAX(b.pp) AS max_prev,
    COUNT(*) AS customers,
    ROUND(AVG(c."Purchase Amount (USD)")::NUMERIC, 2) AS avg_purchase
FROM customer_shopping_behavior c
JOIN buckets b ON b.pp = c."Previous Purchases"
GROUP BY b.grp
ORDER BY b.grp;

-- Q8 - Top 3 products within each category (RANK keeps ties)
WITH product_ranking AS (
    SELECT "Category","Item Purchased",
        COUNT(*) AS total_records,
        RANK() OVER (PARTITION BY "Category" ORDER BY COUNT(*) DESC) AS product_rank
    FROM customer_shopping_behavior
    GROUP BY "Category", "Item Purchased"
)
SELECT "Category", "Item Purchased", total_records, product_rank
FROM product_ranking
WHERE product_rank <= 3
ORDER BY "Category", product_rank, "Item Purchased";

-- Q9 - Subscription rate by previous purchase bucket
WITH purchase_buckets AS (
    SELECT
        CASE
            WHEN "Previous Purchases" BETWEEN 1 AND 5 THEN '1-5'
            WHEN "Previous Purchases" BETWEEN 6 AND 10 THEN '6-10'
            WHEN "Previous Purchases" BETWEEN 11 AND 20 THEN '11-20'
            WHEN "Previous Purchases" BETWEEN 21 AND 30 THEN '21-30'
            WHEN "Previous Purchases" BETWEEN 31 AND 40 THEN '31-40'
            WHEN "Previous Purchases" BETWEEN 41 AND 50 THEN '41-50'
        END AS purchase_bucket,
        "Subscription Status"
    FROM customer_shopping_behavior
)
SELECT
    purchase_bucket,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE "Subscription Status" = 'Yes') AS subscribed_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE "Subscription Status" = 'Yes') / COUNT(*),2) AS subscription_rate
FROM purchase_buckets
GROUP BY purchase_bucket
ORDER BY MIN(
    CASE purchase_bucket
        WHEN '1-5' THEN 1 WHEN '6-10' THEN 2 WHEN '11-20' THEN 3
        WHEN '21-30' THEN 4 WHEN '31-40' THEN 5 WHEN '41-50' THEN 6
    END
);

-- Q10 - Purchase amount by age group: totals, contribution and average
WITH age_segments AS (
    SELECT
        CASE
            WHEN "Age" BETWEEN 18 AND 30 THEN 'Young Adult'
            WHEN "Age" BETWEEN 31 AND 45 THEN 'Adult'
            WHEN "Age" BETWEEN 46 AND 60 THEN 'Middle-age'
            WHEN "Age" BETWEEN 61 AND 100 THEN 'Senior'
        END AS age_group,
        "Purchase Amount (USD)" AS purchase_amount
    FROM customer_shopping_behavior
)
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(purchase_amount) AS total_purchase_amount,
    ROUND(AVG(purchase_amount)::NUMERIC, 2) AS avg_purchase,
    ROUND(SUM(purchase_amount) * 100.0 / SUM(SUM(purchase_amount)) OVER (),2) AS contribution_pct
FROM age_segments
GROUP BY age_group
ORDER BY total_purchase_amount DESC;
