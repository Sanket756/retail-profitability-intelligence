import pandas as pd
from src.data_cleaning import standardize_and_clean
from src.feature_engineering import add_features

def sample():
    return pd.DataFrame({"Order Date":["2020-01-01","2020-01-02"],"Ship Date":["2020-01-03","2020-01-04"],"Sales":[100,50],"Quantity":[1,2],"Discount":[0,0.5],"Profit":[20,-10],"Customer ID":["A","B"],"Order ID":["O1","O2"]})

def test_standardize_dates_and_numeric():
    df=standardize_and_clean(sample())
    assert str(df.order_date.dtype).startswith("datetime64")
    assert df.sales.sum()==150

def test_feature_engineering_retains_losses():
    df=add_features(standardize_and_clean(sample()))
    assert list(df.profitability_classification)==["Profitable","Loss-making"]
    assert df.shipping_days.tolist()==[2,2]
