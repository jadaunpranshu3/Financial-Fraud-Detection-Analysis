# 💳 Financial Fraud Detection Analysis

Exploratory analysis of 6.3 million mobile-money transactions to find where fraud happens and what it looks like, using **Python, Pandas, Matplotlib and MySQL**.

## 📌 Problem

Fraud is rare but expensive. This project answers four questions a fraud team would ask:

1. How rare is fraud in the data?
2. Which transaction types does it happen in?
3. How do fraudulent transactions differ in amount from normal ones?
4. Where should a bank put its monitoring rules first?

## 📂 Dataset

- Synthetic mobile-money transaction log (PaySim), from Kaggle: *Synthetic Financial Datasets For Fraud Detection*
- **6,362,620 rows × 11 columns**
- Columns: `step`, `type`, `amount`, `nameOrig`, `oldbalanceOrg`, `newbalanceOrig`, `nameDest`, `oldbalanceDest`, `newbalanceDest`, `isFraud`, `isFlaggedFraud`
- The dataset is not included in this repo because of its size. Download it from Kaggle and set the path in the notebook.

## 🔍 Key Findings

| Finding | Number |
|---|---|
| Total transactions | 6,362,620 |
| Fraudulent transactions | 8,213 (**0.13%**) |
| Fraud in `CASH_OUT` | 4,116 |
| Fraud in `TRANSFER` | 4,097 |
| Fraud in `PAYMENT`, `CASH_IN`, `DEBIT` | **0** |
| Fraud rate within `TRANSFER` | **0.77%** |
| Fraud rate within `CASH_OUT` | 0.18% |
| Average fraud amount | 1,467,967 |
| Average non-fraud amount | 178,197 (fraud is ~8× larger) |
| Median fraud amount | 441,423 |
| Largest fraud amount | 10,000,000 |

**What this means**

- **The data is extremely imbalanced.** Only about 1 in 775 transactions is fraud, so accuracy alone would be a misleading metric.
- **Fraud only appears in `CASH_OUT` and `TRANSFER`.** The other three types had no fraud at all.
- **`TRANSFER` is riskier per transaction.** Fraud counts are almost equal in both types, but `TRANSFER` is a much smaller type (532,909 transactions vs 2,237,500 for `CASH_OUT`), so its fraud rate is about 4× higher.
- **Fraudulent transactions are much larger** on average than normal ones.

## 💡 Business Recommendations

- Prioritise monitoring on `TRANSFER` and `CASH_OUT`. Rules on the other three types would catch nothing in this data.
- Apply extra verification to high-value `TRANSFER` transactions first, since they have the highest fraud rate.
- Because fraud is so rare, use models and metrics built for imbalanced data (precision, recall, PR-AUC) rather than accuracy.

## 🛠️ Tech Stack

Python · Pandas · NumPy · Matplotlib · MySQL · SQLAlchemy · PyMySQL · Jupyter Notebook

## 📊 What the Notebook Covers

1. Loading and inspecting the dataset
2. Connecting to MySQL and loading a 1,000-row sample into a `transactions` table
3. Fraud vs non-fraud counts and percentages
4. Fraud by transaction type, fraud rate by type, and average amounts
5. Visualisations: class balance, type distribution, average amount (fraud vs non-fraud), fraud by type, amount distribution
6. Business summary and recommendations

## ▶️ How to Run

```bash
git clone https://github.com/jadaunpranshu3/Financial-Fraud-Detection-Analysis.git
cd Financial-Fraud-Detection-Analysis
pip install pandas numpy matplotlib mysql-connector-python sqlalchemy pymysql jupyter
jupyter notebook
```

1. Download the dataset from Kaggle and update the CSV path in the notebook.
2. For the MySQL section, create a database and a `transactions` table, then provide your own credentials. Do not hard-code your password in the notebook.

## ⚠️ Limitations

- The data is **synthetic**, so real-world fraud patterns will differ.
- This is descriptive analysis. No predictive model has been built yet.
- The MySQL section currently uses a 1,000-row sample, not the full dataset.

## 🚀 Next Steps

- Build a baseline classifier (Logistic Regression, XGBoost) with imbalance handling and evaluate with precision, recall and PR-AUC
- Add a SQL file with analysis queries run on the full dataset
- Build a Power BI / Tableau dashboard
