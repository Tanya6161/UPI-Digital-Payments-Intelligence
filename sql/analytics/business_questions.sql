-- ============================================
-- TOTAL PAYMENT TRANSACTIONS
-- ============================================

SELECT
    COUNT(*) AS total_transactions
FROM customer_payment_transactions;

-- ============================================
-- TOTAL FRAUD CASES
-- ============================================

SELECT
    COUNT(*) AS fraud_transactions
FROM customer_payment_transactions
WHERE fraud = 1;

-- ============================================
-- FRAUD RATE
-- ============================================

SELECT
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_percentage
FROM customer_payment_transactions;

-- ============================================
-- TOP FRAUD MERCHANTS
-- ============================================

SELECT
    merchant,
    COUNT(*) AS fraud_cases
FROM customer_payment_transactions
WHERE fraud = 1
GROUP BY merchant
ORDER BY fraud_cases DESC
LIMIT 10;

-- ============================================
-- CATEGORY FRAUD RISK
-- ============================================

SELECT
    category,
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_rate
FROM customer_payment_transactions
GROUP BY category
ORDER BY fraud_rate DESC;

-- ============================================
-- AGE GROUP FRAUD ANALYSIS
-- ============================================

SELECT
    age_group,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraud_cases,
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_rate
FROM customer_payment_transactions
GROUP BY age_group
ORDER BY fraud_rate DESC;

-- ============================================
-- HIGH VALUE TRANSACTION ANALYSIS
-- ============================================

SELECT
    high_value_flag,
    COUNT(*) AS transactions,
    ROUND(AVG(amount), 2) AS avg_amount
FROM customer_payment_transactions
GROUP BY high_value_flag;
