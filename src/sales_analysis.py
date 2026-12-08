def monthly_sales(df):
    return df.groupby("year_month",as_index=False).agg(sales=("sales","sum"),profit=("profit","sum"),orders=("order_id","nunique"))
