# Financial Fraud Detection Analysis

Analysis of 6.3 million mobile-money transactions to find where fraud happens and how it differs from normal transactions. Done in Python (Pandas, Matplotlib) with a MySQL connection.

## Dataset

PaySim synthetic transaction data from Kaggle ("Synthetic Financial Datasets For Fraud Detection").
6,362,620 rows and 11 columns: step, type, amount, nameOrig, oldbalanceOrg, newbalanceOrig, nameDest, oldbalanceDest, newbalanceDest, isFraud, isFlaggedFraud.

The CSV is not included in this repo because of its size. Download it from Kaggle and change the file path in the notebook.

## What I found

- Only 8,213 of 6,362,620 transactions are fraud (0.13%), so the data is highly imbalanced.
- Fraud happens only in two transaction types: CASH_OUT (4,116) and TRANSFER (4,097). PAYMENT, CASH_IN and DEBIT had no fraud.
- TRANSFER has a higher fraud rate than CASH_OUT (0.77% vs 0.18%), because there are far fewer TRANSFER transactions overall (532,909 vs 2,237,500).
- Fraud transactions are much bigger. Average fraud amount is 1,467,967 compared to 178,197 for normal transactions, about 8 times higher.
- Median fraud amount is 441,423 and the largest is 10,000,000.

## Recommendations

- Focus monitoring on TRANSFER and CASH_OUT, since fraud only appears there.
- Add extra checks for high-value TRANSFER transactions first.
- Because fraud is so rare, accuracy is not a good metric. Precision and recall should be used for any model.

## Tools

Python, Pandas, NumPy, Matplotlib, MySQL, SQLAlchemy, Jupyter Notebook

## What is in the notebook

1. Loading and checking the data
2. Loading a 1,000-row sample into a MySQL table and reading it back
3. Fraud vs non-fraud counts
4. Fraud by transaction type and average amounts
5. Charts for class balance, transaction types, average amounts and amount distribution
6. Summary and recommendations

## How to run

1. Clone the repo and install: pandas, numpy, matplotlib, mysql-connector-python, sqlalchemy, pymysql, jupyter
2. Download the dataset from Kaggle and update the path in the notebook
3. For the MySQL part, create a database and a `transactions` table and use your own credentials

## Limitations

- The data is synthetic, so real fraud may look different.
- This is descriptive analysis only. No prediction model yet.
- The MySQL part uses only a 1,000-row sample.

## Next steps

- Build a simple fraud classifier (Logistic Regression, XGBoost) and check precision and recall
- Run the SQL queries in `queries.sql` on the full dataset
- Make a Power BI or Tableau dashboard
