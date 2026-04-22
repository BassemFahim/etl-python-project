import sqlite3

def load_data(df, db_path="transactions.db"):
    conn = sqlite3.connect(db_path)
    df.to_sql("clean_transactions", conn, if_exists="replace", index=False)
    conn.close()
    print("Data Loaded into DB")