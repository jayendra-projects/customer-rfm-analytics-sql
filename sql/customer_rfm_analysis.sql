-- ============================================================
-- CUSTOMER TRANSACTION & RFM ANALYTICS
-- Platform: Google BigQuery
--
-- Analysis areas:
-- 1. Data Quality
-- 2. Data Preparation
-- 3. Product Performance
-- 4. Customer RFM Analysis
-- 5. RFM Customer Segmentation
-- 6. Customer Engagement Analysis
-- ============================================================


-- ============================================================
-- 1. DATA QUALITY
-- ============================================================

-- Check missing values in attributes required for
-- product performance analysis.

SELECT
    COUNT(*) AS rows_with_nulls
FROM `mis784-a1-468301.Assignment1.Transaction`
WHERE Customer_ID IS NULL
   OR Transaction_ID IS NULL
   OR Transaction_Date IS NULL
   OR Product_Description IS NULL
   OR Transaction_Rating IS NULL;


-- Check missing values in attributes required for RFM analysis.

SELECT
    COUNTIF(Customer_ID IS NULL) AS null_customer_id,
    COUNTIF(Transaction_Date IS NULL) AS null_transaction_date,
    COUNTIF(Quantity IS NULL) AS null_quantity,
    COUNTIF(Avg_Price IS NULL) AS null_avg_price,
    COUNTIF(Delivery_Charges IS NULL) AS null_delivery_charges,
    COUNTIF(Discount_pct IS NULL) AS null_discount_pct
FROM `mis784-a1-468301.Assignment1.Transaction`;



-- ============================================================
-- 2. DATA PREPARATION
-- ============================================================

-- Create a cleaned transaction view.
-- Missing delivery charges and discounts are replaced with zero,
-- while records missing essential RFM attributes are excluded.

CREATE OR REPLACE VIEW
    `mis784-a1-468301.Assignment1.Transaction_Cleaned` AS

SELECT
    Customer_ID,
    Transaction_ID,
    Transaction_Date,
    Quantity,
    Avg_Price,
    IFNULL(Delivery_Charges, 0) AS Delivery_Charges,
    IFNULL(Discount_pct, 0) AS Discount_pct

FROM `mis784-a1-468301.Assignment1.Transaction`

WHERE Customer_ID IS NOT NULL
  AND Transaction_Date IS NOT NULL
  AND Quantity IS NOT NULL
  AND Avg_Price IS NOT NULL;



-- ============================================================
-- 3. PRODUCT PERFORMANCE ANALYSIS
-- ============================================================

-- 3.1 Unique customers purchasing each product

SELECT
    Product_Description,
    COUNT(DISTINCT Customer_ID) AS unique_customers

FROM `mis784-a1-468301.Assignment1.Transaction`

GROUP BY Product_Description
ORDER BY unique_customers DESC;


-- 3.2 Total transaction volume by product

SELECT
    Product_Description,
    COUNT(Transaction_ID) AS total_transactions

FROM `mis784-a1-468301.Assignment1.Transaction`

GROUP BY Product_Description
ORDER BY total_transactions DESC;


-- 3.3 Average customer transaction rating by product

SELECT
    Product_Description,
    ROUND(AVG(Transaction_Rating), 2) AS avg_transaction_rating

FROM `mis784-a1-468301.Assignment1.Transaction`

GROUP BY Product_Description
ORDER BY avg_transaction_rating DESC;



-- ============================================================
-- 4. CUSTOMER RFM ANALYSIS
-- ============================================================

-- Calculate customer-level:
-- Recency   = days since most recent transaction
-- Frequency = number of distinct purchase dates
-- Monetary  = total customer spend after discounts and
--             delivery charges

SELECT
    Customer_ID,

    DATE_DIFF(
        CURRENT_DATE(),
        MAX(Transaction_Date),
        DAY
    ) AS recency_score,

    COUNT(DISTINCT Transaction_Date) AS frequency_score,

    ROUND(
        SUM(
            (Quantity * Avg_Price)
            + Delivery_Charges
            - (
                (Quantity * Avg_Price)
                * (Discount_pct / 100)
              )
        ),
        2
    ) AS monetary_score

FROM `mis784-a1-468301.Assignment1.Transaction_Cleaned`

GROUP BY Customer_ID;



-- ============================================================
-- 5. CUSTOMER PURCHASE BEHAVIOUR
-- ============================================================

-- Identify customers based on most recent purchase,
-- purchase frequency and total spending.

SELECT
    Customer_ID,

    MAX(Transaction_Date) AS most_recent_purchase,

    COUNT(DISTINCT Transaction_Date) AS total_purchases,

    ROUND(
        SUM(
            (Quantity * Avg_Price)
            + Delivery_Charges
            - (
                (Quantity * Avg_Price)
                * (Discount_pct / 100)
              )
        ),
        2
    ) AS total_spent

FROM `mis784-a1-468301.Assignment1.Transaction_Cleaned`

GROUP BY Customer_ID

ORDER BY
    most_recent_purchase DESC,
    total_purchases DESC,
    total_spent DESC;



-- ============================================================
-- 6. RFM QUINTILE SCORING
-- ============================================================

-- Calculate raw RFM values and assign quintile scores using
-- BigQuery window functions.

WITH rfm_scores AS (

    SELECT
        Customer_ID,

        DATE_DIFF(
            CURRENT_DATE(),
            MAX(Transaction_Date),
            DAY
        ) AS recency_score,

        COUNT(DISTINCT Transaction_Date) AS frequency_score,

        ROUND(
            SUM(
                (Quantity * Avg_Price)
                + Delivery_Charges
                - (
                    (Quantity * Avg_Price)
                    * (Discount_pct / 100)
                  )
            ),
            2
        ) AS monetary_score

    FROM `mis784-a1-468301.Assignment1.Transaction_Cleaned`

    GROUP BY Customer_ID
),

rfm_quintiles AS (

    SELECT
        Customer_ID,
        recency_score,
        frequency_score,
        monetary_score,

        NTILE(5) OVER (
            ORDER BY recency_score DESC
        ) AS recency_quintile,

        NTILE(5) OVER (
            ORDER BY frequency_score ASC
        ) AS frequency_quintile,

        NTILE(5) OVER (
            ORDER BY monetary_score ASC
        ) AS monetary_quintile

    FROM rfm_scores
)

SELECT
    Customer_ID,
    recency_score,
    frequency_score,
    monetary_score,
    recency_quintile,
    frequency_quintile,
    monetary_quintile,

    CONCAT(
        recency_quintile,
        frequency_quintile,
        monetary_quintile
    ) AS rfm_code

FROM rfm_quintiles

ORDER BY rfm_code DESC;



-- ============================================================
-- 7. CUSTOMER SEGMENTATION
-- ============================================================

-- Translate RFM quintiles into commercially interpretable
-- customer segments.

WITH rfm_scores AS (

    SELECT
        Customer_ID,

        DATE_DIFF(
            CURRENT_DATE(),
            MAX(Transaction_Date),
            DAY
        ) AS recency_score,

        COUNT(DISTINCT Transaction_Date) AS frequency_score,

        ROUND(
            SUM(
                (Quantity * Avg_Price)
                + Delivery_Charges
                - (
                    (Quantity * Avg_Price)
                    * (Discount_pct / 100)
                  )
            ),
            2
        ) AS monetary_score

    FROM `mis784-a1-468301.Assignment1.Transaction_Cleaned`

    GROUP BY Customer_ID
),

rfm_quintiles AS (

    SELECT
        Customer_ID,
        recency_score,
        frequency_score,
        monetary_score,

        NTILE(5) OVER (
            ORDER BY recency_score DESC
        ) AS recency_quintile,

        NTILE(5) OVER (
            ORDER BY frequency_score ASC
        ) AS frequency_quintile,

        NTILE(5) OVER (
            ORDER BY monetary_score ASC
        ) AS monetary_quintile

    FROM rfm_scores
),

rfm_segments AS (

    SELECT
        *,

        CONCAT(
            recency_quintile,
            frequency_quintile,
            monetary_quintile
        ) AS rfm_code,

        CASE
            WHEN recency_quintile = 5
             AND frequency_quintile = 5
             AND monetary_quintile = 5
                THEN 'Platinum'

            WHEN recency_quintile >= 4
             AND frequency_quintile >= 4
             AND monetary_quintile >= 4
                THEN 'Gold'

            WHEN recency_quintile >= 3
             AND frequency_quintile >= 3
             AND monetary_quintile >= 3
                THEN 'Silver'

            WHEN recency_quintile >= 2
             AND frequency_quintile >= 2
             AND monetary_quintile >= 2
                THEN 'Bronze'

            ELSE 'Other'

        END AS customer_segment

    FROM rfm_quintiles
)

SELECT
    Customer_ID,
    recency_score,
    frequency_score,
    monetary_score,
    recency_quintile,
    frequency_quintile,
    monetary_quintile,
    rfm_code,
    customer_segment

FROM rfm_segments

ORDER BY rfm_code DESC;



-- ============================================================
-- 8. CUSTOMER ENGAGEMENT BY RFM SEGMENT
-- ============================================================

-- Combine RFM customer segments with engagement information
-- to compare monetary value, email engagement, advertising
-- interaction and chatbot usage.

WITH rfm_scores AS (

    SELECT
        Customer_ID,

        DATE_DIFF(
            CURRENT_DATE(),
            MAX(Transaction_Date),
            DAY
        ) AS recency_score,

        COUNT(DISTINCT Transaction_Date) AS frequency_score,

        ROUND(
            SUM(
                (Quantity * Avg_Price)
                + Delivery_Charges
                - (
                    (Quantity * Avg_Price)
                    * (Discount_pct / 100)
                  )
            ),
            2
        ) AS monetary_score

    FROM `mis784-a1-468301.Assignment1.Transaction_Cleaned`

    GROUP BY Customer_ID
),

rfm_quintiles AS (

    SELECT
        Customer_ID,
        recency_score,
        frequency_score,
        monetary_score,

        NTILE(5) OVER (
            ORDER BY recency_score DESC
        ) AS recency_quintile,

        NTILE(5) OVER (
            ORDER BY frequency_score ASC
        ) AS frequency_quintile,

        NTILE(5) OVER (
            ORDER BY monetary_score ASC
        ) AS monetary_quintile

    FROM rfm_scores
),

rfm_segments AS (

    SELECT
        Customer_ID,
        recency_quintile,
        frequency_quintile,
        monetary_quintile,

        CONCAT(
            recency_quintile,
            frequency_quintile,
            monetary_quintile
        ) AS rfm_code,

        CASE
            WHEN recency_quintile = 5
             AND frequency_quintile = 5
             AND monetary_quintile = 5
                THEN 'Platinum'

            WHEN recency_quintile >= 4
             AND frequency_quintile >= 4
             AND monetary_quintile >= 4
                THEN 'Gold'

            WHEN recency_quintile >= 3
             AND frequency_quintile >= 3
             AND monetary_quintile >= 3
                THEN 'Silver'

            WHEN recency_quintile >= 2
             AND frequency_quintile >= 2
             AND monetary_quintile >= 2
                THEN 'Bronze'

            ELSE 'Other'

        END AS rfm_segment

    FROM rfm_quintiles
)

SELECT
    s.rfm_segment,

    ROUND(
        AVG(q.monetary_score),
        2
    ) AS avg_monetary_value,

    ROUND(
        AVG(c.Email_Opened_Count),
        2
    ) AS avg_email_opens,

    ROUND(
        AVG(c.Clicked_Ad_Campaigns),
        2
    ) AS avg_ad_clicks,

    ROUND(
        AVG(c.Chatbot_Usage_Count),
        2
    ) AS avg_chatbot_usage,

    COUNT(s.Customer_ID) AS total_customers

FROM rfm_segments s

JOIN `mis784-a1-468301.Assignment1.Customer_Cleaned` c
    ON s.Customer_ID = c.Customer_ID

JOIN rfm_scores q
    ON s.Customer_ID = q.Customer_ID

GROUP BY s.rfm_segment

ORDER BY avg_monetary_value DESC;
