import pandas as pd
from sqlalchemy import create_engine
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parent.parent


engine = create_engine(
    "postgresql://postgres:postgres@localhost:5432/customer_lifecycle"
)


clean_retail = pd.read_csv(
    BASE_DIR / "data" / "clean_retail.csv"
)


customer_lifecycle = pd.read_csv(
    BASE_DIR / "data" / "customer_lifecycle.csv"
)


print("Clean Retail Dataset")
print(clean_retail.shape)


print("\nCustomer Lifecycle Dataset")
print(customer_lifecycle.shape)


clean_retail.to_sql(
    "retail_transactions",
    engine,
    if_exists="replace",
    index=False
)


customer_lifecycle.to_sql(
    "customer_lifecycle",
    engine,
    if_exists="replace",
    index=False
)


print("Database upload berhasil")