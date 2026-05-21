-- ============================================
-- HIGH VALUE FRAUD TRANSACTIONS
-- ============================================

SELECT *
FROM customer_payment_transactions
WHERE fraud = 1
AND high_value_flag = 1;

-- ============================================
-- TOP RISKY MERCHANTS
-- ============================================

SELECT
    merchant,
    COUNT(*) AS fraud_cases
FROM customer_payment_transactions
WHERE fraud = 1
GROUP BY merchant
HAVING COUNT(*) > 5
ORDER BY fraud_cases DESC;

-- ============================================
-- FRAUD BY GENDER
-- ============================================

SELECT
    gender,
    COUNT(*) AS fraud_cases
FROM customer_payment_transactions
WHERE fraud = 1
GROUP BY gender;

-- ============================================
-- FRAUD BY AMOUNT BUCKET
-- ============================================

SELECT
    amount_bucket,
    COUNT(*) AS fraud_cases
FROM customer_payment_transactions
WHERE fraud = 1
GROUP BY amount_bucket
ORDER BY fraud_cases DESC;

-- ============================================
-- SUSPICIOUS NETWORK TRANSACTIONS
-- ============================================

SELECT *
FROM payment_network_transactions
WHERE fraud = 1
AND weight > 1000;