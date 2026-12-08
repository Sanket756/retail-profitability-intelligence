import pandas as pd

def load_data(path):
    """Load the Superstore CSV using the source file's Latin-1 encoding."""
    return pd.read_csv(path, encoding="latin1")

def standardize_and_clean(raw):
    df=raw.copy()
    df.columns=[c.strip().lower().replace(" ","_").replace("-","_") for c in df.columns]
    for c in ["order_date","ship_date"]: df[c]=pd.to_datetime(df[c], errors="coerce")
    for c in ["sales","quantity","discount","profit","postal_code"]: df[c]=pd.to_numeric(df[c], errors="coerce")
    return df
