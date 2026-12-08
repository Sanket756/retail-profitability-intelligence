import numpy as np, pandas as pd

def add_features(df):
    x=df.copy(); x["order_year"]=x.order_date.dt.year; x["order_month"]=x.order_date.dt.month; x["year_month"]=x.order_date.dt.to_period("M").astype(str)
    x["shipping_days"]=(x.ship_date-x.order_date).dt.days; x["profit_margin"]=np.where(x.sales.ne(0),x.profit/x.sales,np.nan)
    x["discount_group"]=pd.cut(x.discount,[-.001,0,.1,.2,.3,1],labels=["No Discount","1-10%","11-20%","21-30%","Above 30%"]).astype(str)
    x["order_value_group"]=pd.cut(x.sales,[-np.inf,100,500,1000,np.inf],labels=["Under $100","$100-$500","$500-$1,000","Above $1,000"]).astype(str)
    cust=x.groupby("customer_id").agg(customer_purchase_frequency=("order_id","nunique"),customer_revenue_contribution=("sales","sum"))
    x=x.join(cust,on="customer_id"); x["profitability_classification"]=np.where(x.profit<0,"Loss-making",np.where(x.profit==0,"Break-even","Profitable")); return x
