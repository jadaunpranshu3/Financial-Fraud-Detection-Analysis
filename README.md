# Financial Fraud Detection Analysis

In this project I analysed about 6.3 million mobile money transactions to see where fraud happens and how it is different from normal transactions. I used Python (Pandas, Matplotlib) for the analysis and MySQL for the SQL queries.

## Dataset

I used the PaySim dataset from Kaggle (Synthetic Financial Datasets For Fraud Detection). It has 6,362,620 rows and 11 columns: step, type, amount, nameOrig, oldbalanceOrg, newbalanceOrig, nameDest, oldbalanceDest, newbalanceDest, isFraud and isFlaggedFraud.

The csv file is too big for GitHub so it is not in this repo. You can download it from Kaggle and change the path in the notebook.

## What I found

- Only 8,213 out of 6,362,620 transactions are fraud, which is about 0.13%. So the data is very imbalanced.
- Fraud only happens in CASH_OUT (4,116) and TRANSFER (4,097). There was no fraud in PAYMENT, CASH_IN or DEBIT.
- The number of frauds is almost the same in both types, but TRANSFER has far fewer transactions (532,909 vs 2,237,500), so its fraud rate is higher: 0.77% for TRANSFER and 0.18% for CASH_OUT.
- Fraud transactions are bigger. The average fraud amount is 1,467,967 and the average normal amount is 178,197, so about 8 times more.
- The median fraud amount is 441,423 and the biggest one is 10,000,000.

From this, a bank should look at TRANSFER and CASH_OUT first, and put extra checks on large TRANSFER transactions. Accuracy is not a good measure here, since a model that says "no fraud" for everything would still be 99.9% accurate.

## SQL part

I loaded the full dataset into a MySQL table called `transactions` with `load_to_mysql.py`. It reads the csv in chunks of 100,000 rows because the file is large.

`queries.sql` has 10 queries on this table. They cover fraud rate overall and by type, average amounts, the top 10 fraud transactions, total fraud amount by type, ranking types with a CTE and rank(), how often the sender balance ends at 0, fraud by day, and fraud rate by amount range.

## Tools

Python, Pandas, NumPy, Matplotlib, MySQL, SQLAlchemy, Jupyter Notebook

## How to run

1. Install pandas, numpy, matplotlib, sqlalchemy, pymysql and jupyter
2. Download the dataset from Kaggle and change the path in the notebook
3. Create a database called `fintech_db` in MySQL and run `python load_to_mysql.py` (it asks for your MySQL password)
4. Open `queries.sql` in MySQL Workbench and run the queries

## Limitations

The data is synthetic, so real fraud may look different. This is only analysis and I have not built a prediction model yet.

## What I want to add next

- A simple model (logistic regression, XGBoost) checked with precision and recall
- A Power BI or Tableau dashboard
