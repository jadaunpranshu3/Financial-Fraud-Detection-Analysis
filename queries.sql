-- =====================================================
-- Financial Fraud Detection Analysis - SQL Queries
-- Database: fintech_db | Table: transactions (MySQL 8+)
-- Columns: step, type, amount, nameOrig, oldbalanceOrg,
--          newbalanceOrg, nameDest, oldbalanceDest,
--          newbalanceDest, isFraud, isFlaggedFraud
-- =====================================================


-- 1. Overall fraud rate
SELECT
    COUNT(*)                                   AS total_transactions,
    SUM(isFraud)                               AS fraud_transactions,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 3)  AS fraud_percentage
FROM transactions;


-- 2. Number of fraud transactions by type
SELECT
    type,
    COUNT(*) AS fraud_count
FROM transactions
WHERE isFraud = 1
GROUP BY type
ORDER BY fraud_count DESC;


-- 3. Fraud rate within each transaction type
SELECT
    type,
    COUNT(*)                                   AS total_transactions,
    SUM(isFraud)                               AS fraud_transactions,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 3)  AS fraud_rate_pct
FROM transactions
GROUP BY type
ORDER BY fraud_rate_pct DESC;


-- 4. Average amount: fraud vs non-fraud
SELECT
    isFraud,
    COUNT(*)              AS transactions,
    ROUND(AVG(amount), 2) AS avg_amount,
    ROUND(MAX(amount), 2) AS max_amount
FROM transactions
GROUP BY isFraud;


-- 5. Top 10 largest fraudulent transactions
SELECT
    step, type, amount, nameOrig, nameDest
FROM transactions
WHERE isFraud = 1
ORDER BY amount DESC
LIMIT 10;


-- 6. Total money lost to fraud, by type
SELECT
    type,
    ROUND(SUM(amount), 2) AS total_fraud_amount
FROM transactions
WHERE isFraud = 1
GROUP BY type
ORDER BY total_fraud_amount DESC;


-- 7. Rank transaction types by fraud rate (CTE + window function)
WITH type_stats AS (
    SELECT
        type,
        COUNT(*)                                   AS total_transactions,
        SUM(isFraud)                               AS fraud_transactions,
        ROUND(SUM(isFraud) * 100.0 / COUNT(*), 3)  AS fraud_rate_pct
    FROM transactions
    GROUP BY type
)
SELECT
    type,
    total_transactions,
    fraud_transactions,
    fraud_rate_pct,
    RANK() OVER (ORDER BY fraud_rate_pct DESC) AS risk_rank
FROM type_stats;


-- 8. How often does the sender's account get emptied?
--    (fraud vs non-fraud, only where the sender had money)
SELECT
    isFraud,
    COUNT(*) AS transactions,
    SUM(CASE WHEN newbalanceOrg = 0 THEN 1 ELSE 0 END) AS emptied_accounts,
    ROUND(SUM(CASE WHEN newbalanceOrg = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)
        AS pct_emptied
FROM transactions
WHERE oldbalanceOrg > 0
GROUP BY isFraud;


-- 9. Fraud by day (step = 1 hour, so 24 steps = 1 day)
SELECT
    FLOOR((step - 1) / 24) + 1 AS day_number,
    COUNT(*)                   AS transactions,
    SUM(isFraud)               AS fraud_transactions
FROM transactions
GROUP BY day_number
ORDER BY day_number;


-- 10. Amount bands: where does fraud concentrate?
SELECT
    CASE
        WHEN amount < 10000   THEN '1. Under 10K'
        WHEN amount < 100000  THEN '2. 10K - 100K'
        WHEN amount < 1000000 THEN '3. 100K - 1M'
        ELSE                       '4. Over 1M'
    END AS amount_band,
    COUNT(*)                                   AS transactions,
    SUM(isFraud)                               AS fraud_transactions,
    ROUND(SUM(isFraud) * 100.0 / COUNT(*), 3)  AS fraud_rate_pct
FROM transactions
GROUP BY amount_band
ORDER BY amount_band;


-- 11. Is the existing fraud flag any good?
--     (isFlaggedFraud = what the system flagged, isFraud = actual fraud)
SELECT
    isFlaggedFraud,
    isFraud,
    COUNT(*) AS transactions
FROM transactions
GROUP BY isFlaggedFraud, isFraud
ORDER BY isFlaggedFraud, isFraud;
