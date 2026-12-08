def product_profitability(df):
    return df.groupby(["product_id","product_name"],as_index=False).agg(sales=("sales","sum"),profit=("profit","sum"),quantity=("quantity","sum")).sort_values("profit",ascending=False)
