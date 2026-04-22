import pandas as pd

def clean_amount(amount):
    try:
        return float(str(amount).replace('$', ''))
    except:
        return 0

def clean_date(date):
    for fmt in ("%Y-%m-%d", "%Y/%m/%d", "%d-%b-%Y"):
        try:
            return pd.to_datetime(date, format=fmt)
        except:
            continue
    return pd.Timestamp.now()

def transform_data(df):
    df['amount'] = df['amount'].apply(clean_amount)
    df['txn_date'] = df['txn_date'].apply(clean_date)
    df['customer_name'] = df['customer_name'].fillna('UNKNOWN')
    
    print("Data Transformed:")
    print(df.head())
    
    return df