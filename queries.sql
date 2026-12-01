-- fraud analysis queries (MySQL 8)
-- database: fintech_db, table: transactions

-- total transactions and fraud percentage
select count(*) as total,
       sum(isFraud) as fraud_count,
       round(sum(isFraud) * 100.0 / count(*), 3) as fraud_pct
from transactions;

-- fraud count by transaction type
select type, count(*) as fraud_count
from transactions
where isFraud = 1
group by type
order by fraud_count desc;

-- fraud rate inside each type
select type,
       count(*) as total,
       sum(isFraud) as fraud_count,
       round(sum(isFraud) * 100.0 / count(*), 3) as fraud_rate_pct
from transactions
group by type
order by fraud_rate_pct desc;

-- average amount for fraud and non-fraud
select isFraud,
       count(*) as total,
       round(avg(amount), 2) as avg_amount,
       max(amount) as max_amount
from transactions
group by isFraud;

-- 10 biggest fraud transactions
select step, type, amount, nameOrig, nameDest
from transactions
where isFraud = 1
order by amount desc
limit 10;

-- total fraud amount by type
select type, round(sum(amount), 2) as fraud_amount
from transactions
where isFraud = 1
group by type
order by fraud_amount desc;

-- rank types by fraud rate (cte + window function)
with type_stats as (
    select type,
           count(*) as total,
           sum(isFraud) as fraud_count,
           round(sum(isFraud) * 100.0 / count(*), 3) as fraud_rate_pct
    from transactions
    group by type
)
select type, total, fraud_count, fraud_rate_pct,
       rank() over (order by fraud_rate_pct desc) as risk_rank
from type_stats;

-- how often is the sender balance left at 0 (only where sender had money)
select isFraud,
       count(*) as total,
       sum(case when newbalanceOrg = 0 then 1 else 0 end) as balance_zero,
       round(sum(case when newbalanceOrg = 0 then 1 else 0 end) * 100.0 / count(*), 2) as pct_zero
from transactions
where oldbalanceOrg > 0
group by isFraud;

-- fraud per day (step is 1 hour, so 24 steps = 1 day)
select floor((step - 1) / 24) + 1 as day_no,
       count(*) as total,
       sum(isFraud) as fraud_count
from transactions
group by day_no
order by day_no;

-- fraud rate by amount range
select case
           when amount < 10000 then '1. under 10k'
           when amount < 100000 then '2. 10k to 100k'
           when amount < 1000000 then '3. 100k to 1m'
           else '4. over 1m'
       end as amount_range,
       count(*) as total,
       sum(isFraud) as fraud_count,
       round(sum(isFraud) * 100.0 / count(*), 3) as fraud_rate_pct
from transactions
group by amount_range
order by amount_range;
