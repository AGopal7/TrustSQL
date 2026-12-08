import csv
import os
import sys
from pathlib import Path

import psycopg2
from psycopg2 import sql

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "data" / "raw"

TABLE_FILES = [
    ("customers", "olist_customers_dataset.csv"),
    ("sellers", "olist_sellers_dataset.csv"),
    (
        "product_category_translation",
        "product_category_name_translation.csv",
    ),
    ("products", "olist_products_dataset.csv"),
    ("orders", "olist_orders_dataset.csv"),
    ("order_items", "olist_order_items_dataset.csv"),
    ("order_payments", "olist_order_payments_dataset.csv"),
    ("order_reviews", "olist_order_reviews_dataset.csv"),
    ("geolocation", "olist_geolocation_dataset.csv"),
]


def main():
    database = os.environ.get("TRUSTSQL_LOAD_DB", "")

    if database != "trustsql_repro_test":
        sys.exit(
            "Safety check failed: set TRUSTSQL_LOAD_DB "
            "to trustsql_repro_test."
        )

    connection = psycopg2.connect(
        dbname=database,
        user=os.environ.get("PGUSER") or os.environ.get("USER"),
        host=os.environ.get("PGHOST", "localhost"),
        port=os.environ.get("PGPORT", "5432"),
    )

    try:
        with connection:
            with connection.cursor() as cursor:
                cursor.execute("SELECT current_database()")
                actual_db = cursor.fetchone()[0]

                if actual_db != "trustsql_repro_test":
                    raise RuntimeError("Unexpected database connection")

                for table, filename in TABLE_FILES:
                    path = DATA_DIR / filename

                    if not path.is_file():
                        raise FileNotFoundError(path)

                    cursor.execute(
                        sql.SQL("SELECT COUNT(*) FROM {}").format(
                            sql.Identifier(table)
                        )
                    )

                    existing = cursor.fetchone()[0]

                    if existing != 0:
                        raise RuntimeError(
                            f"{table} already contains {existing} rows"
                        )

                    with path.open(
                        "r", encoding="utf-8-sig", newline=""
                    ) as file:
                        reader = csv.reader(file)
                        columns = next(reader)

                    with path.open(
                        "r", encoding="utf-8-sig", newline=""
                    ) as file:
                        copy_command = sql.SQL(
                            "COPY {} ({}) FROM STDIN "
                            "WITH (FORMAT CSV, HEADER TRUE)"
                        ).format(
                            sql.Identifier(table),
                            sql.SQL(", ").join(
                                sql.Identifier(column)
                                for column in columns
                            ),
                        )

                        cursor.copy_expert(
                            copy_command.as_string(connection),
                            file,
                        )

                    cursor.execute(
                        sql.SQL("SELECT COUNT(*) FROM {}").format(
                            sql.Identifier(table)
                        )
                    )

                    loaded = cursor.fetchone()[0]

                    print(f"{table}: {loaded:,} rows loaded")

        print("All nine tables loaded successfully.")

    finally:
        connection.close()


if __name__ == "__main__":
    main()