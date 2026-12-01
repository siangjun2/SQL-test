from pathlib import Path

from parser import CSVParser
from sql_api import SQLAPI


CSV_DIR = Path(__file__).resolve().parent / "data" / "Employee"
TABLES = (
    "departments",
    "employees",
    "dept_emp",
    "dept_manager",
    "salaries",
    "titles",
)


def main() -> None:
    sql_api = SQLAPI()
    parser = CSVParser(sql_api)
    sql_api.connect()
    try:
        for table in TABLES:
            df = parser.parse_csv(CSV_DIR / f"{table}.csv", table)
            try:
                row_count = parser.upload_to_sql(df, table)
                sql_api.commit()
            except Exception:
                sql_api.rollback()
                raise
            print(f"Loaded {row_count:,} rows into {table}")
    finally:
        sql_api.close()


if __name__ == "__main__":
    main()
