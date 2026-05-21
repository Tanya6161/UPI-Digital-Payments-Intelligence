-- ============================================
-- CUSTOMER PAYMENT TRANSACTIONS
-- ============================================

CREATE TABLE customer_payment_transactions (

    step INTEGER,
    customer TEXT,
    age REAL,
    gender TEXT,
    zipcodeori TEXT,
    merchant TEXT,
    zipmerchant TEXT,
    category TEXT,
    amount REAL,
    fraud INTEGER,
    amount_bucket TEXT,
    high_value_flag INTEGER,
    fraud_risk_score INTEGER,
    age_group TEXT

);

-- ============================================
-- CUSTOMER TRANSACTIONS
-- ============================================

CREATE TABLE customer_transactions (

    date TEXT,
    category TEXT,
    refno TEXT,
    date1 TEXT,
    withdrawal REAL,
    deposit REAL,
    balance REAL,
    transaction_type TEXT,
    net_transaction REAL

);

-- ============================================
-- PAYMENT NETWORK TRANSACTIONS
-- ============================================

CREATE TABLE payment_network_transactions (

    source TEXT,
    target TEXT,
    weight REAL,
    transaction_type TEXT,
    fraud INTEGER

);