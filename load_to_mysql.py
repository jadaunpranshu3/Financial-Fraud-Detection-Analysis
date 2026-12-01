# loads the paysim csv into mysql (table: transactions)

import pandas as pd
from getpass import getpass
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

csv_path = r"PS_20174392719_1491204439457_log.csv"  # change this to your path

password = getpass("MySQL password: ")
url = URL.create("mysql+pymysql", username="root", password=password,
                 host="localhost", database="fintech_db")
engine = create_engine(url)

total = 0
first = True

for chunk in pd.read_csv(csv_path, chunksize=100000):
    chunk = chunk.rename(columns={"newbalanceOrig": "newbalanceOrg"})
    mode = "replace" if first else "append"
    chunk.to_sql("transactions", engine, if_exists=mode, index=False)
    first = False
    total += len(chunk)
    print(total, "rows done")

print("finished")
