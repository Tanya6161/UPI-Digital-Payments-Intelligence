-- ============================================
-- CUSTOMER FRAUD SUMMARY
-- ============================================

CREATE VIEW customer_fraud_summary AS
SELECT
    gender,
    age_group,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraud_cases,
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_rate
FROM customer_payment_transactions
GROUP BY gender, age_group;

-- ============================================
-- MERCHANT RISK SUMMARY
-- ============================================

CREATE VIEW merchant_risk_summary AS
SELECT
    merchant,
    category,
    COUNT(*) AS total_transactions,
    SUM(fraud) AS fraud_cases,
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_rate
FROM customer_payment_transactions
GROUP BY merchant, category;

-- ============================================
-- NETWORK FRAUD SUMMARY
-- ============================================

CREATE VIEW network_fraud_summary AS
SELECT
    transaction_type,
    COUNT(*) AS transactions,
    SUM(fraud) AS fraud_cases,
    ROUND(
        AVG(fraud) * 100,
        2
    ) AS fraud_rate
FROM payment_network_transactions
GROUP BY transaction_type;