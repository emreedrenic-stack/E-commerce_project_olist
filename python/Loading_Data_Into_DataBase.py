import pandas as pd
from sqlalchemy import create_engine, text


engine = create_engine(
    r'mssql+pyodbc://localhost\SQLEXPRESS/Olist_DB'
    '?driver=ODBC+Driver+17+for+SQL+Server'
    '&trusted_connection=yes'
)

SOURCE_PATH = r'C:\Users\PC\OneDrive\Desktop\Projects\E-commerce_project_olist\Sources'


def load_csv_to_sql(file_name, table_name):
    file_path = rf'{SOURCE_PATH}\{file_name}'

    df = pd.read_csv(
        file_path,
        dtype=str,
        encoding='utf-8'
    )

    df.to_sql(
        table_name,
        con=engine,
        if_exists='append',
        index=False,
        chunksize=1000
    )

    print(f"{table_name} done — {len(df)} rows loaded.")


def check_table_is_empty(table_name):
    with engine.connect() as conn:
        count = conn.execute(text(f"SELECT COUNT(*) FROM {table_name}")).scalar()
    if count != 0:
        raise RuntimeError(
            f"{table_name} already has {count} rows. "
            "Run 01_Create_Raw_Tables.sql first to reset the database."
        )


# Safety check: this loader should run only after 01_Create_Raw_Tables.sql.
for table in [
    "customers", "sellers", "products", "category_translation", "geolocation",
    "orders", "order_items", "order_payments", "order_reviews"
]:
    check_table_is_empty(table)


# Load parent/reference tables first
load_csv_to_sql('olist_customers_dataset.csv', 'customers')
load_csv_to_sql('olist_sellers_dataset.csv', 'sellers')
load_csv_to_sql('olist_products_dataset.csv', 'products')
load_csv_to_sql('product_category_name_translation.csv', 'category_translation')
load_csv_to_sql('olist_geolocation_dataset.csv', 'geolocation')

# Load child/transaction tables after parent/reference tables
load_csv_to_sql('olist_orders_dataset.csv', 'orders')
load_csv_to_sql('olist_order_items_dataset.csv', 'order_items')
load_csv_to_sql('olist_order_payments_dataset.csv', 'order_payments')
load_csv_to_sql('olist_order_reviews_dataset.csv', 'order_reviews')

print("All raw CSV files loaded successfully.")
print("Next step: run 02_Post_Load_ETL.sql in SSMS.")
