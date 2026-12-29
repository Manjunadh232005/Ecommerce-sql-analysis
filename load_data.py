from getpass import getpass
import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

url = URL.create("mysql+pymysql", username="root", password=getpass("MySQL password: "),
                 host="localhost", database="ecommerceanalytics")
engine = create_engine(url)

files = {
    "customers": "olist_customers_dataset.csv",
    "orders": "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "order_reviews": "olist_order_reviews_dataset.csv",
    "products": "olist_products_dataset.csv",
    "product_category_name_translation": "product_category_name_translation.csv",
}
for table, file in files.items():
    df = pd.read_csv(file, encoding="utf-8-sig")
    for col in df.columns:
        if col.endswith(("_date", "_timestamp", "_at")):
            df[col] = pd.to_datetime(df[col])
    df.to_sql(table, engine, if_exists="replace", index=False, chunksize=5000)
    print(table, len(df))