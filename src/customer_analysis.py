def customer_summary(df):
    return df.groupby(["customer_id","customer_name","segment"],as_index=False).agg(sales=("sales","sum"),profit=("profit","sum"),orders=("order_id","nunique"),last_order=("order_date","max"))
