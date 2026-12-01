from datetime import date
from pathlib import Path

import pandas as pd


def parse_gender(value: str) -> str:
    if value not in ("M", "F"):
        raise ValueError(f"Expected 'M' or 'F', got {value!r}")
    return value


TABLE_SCHEMAS = {
    "departments": {
        "dept_no": str,
        "dept_name": str,
    },
    "employees": {
        "emp_no": int,
        "birth_date": date.fromisoformat,
        "first_name": str,
        "last_name": str,
        "gender": parse_gender,
        "hire_date": date.fromisoformat,
    },
    "dept_emp": {
        "emp_no": int,
        "dept_no": str,
        "from_date": date.fromisoformat,
        "to_date": date.fromisoformat,
    },
    "dept_manager": {
        "emp_no": int,
        "dept_no": str,
        "from_date": date.fromisoformat,
        "to_date": date.fromisoformat,
    },
    "salaries": {
        "emp_no": int,
        "salary": int,
        "from_date": date.fromisoformat,
        "to_date": date.fromisoformat,
    },
    "titles": {
        "emp_no": int,
        "title": str,
        "from_date": date.fromisoformat,
        "to_date": date.fromisoformat,
    },
}
NULLABLE_COLUMNS = {"titles": {"to_date"}}


class CSVParser:
    def __init__(self, sql_api):
        self.sql_api = sql_api

    def parse_csv(self, file_path: str | Path, sql_table: str) -> pd.DataFrame:
        schema = TABLE_SCHEMAS[sql_table]
        columns = list(schema)
        source = pd.read_csv(
            file_path,
            dtype=str,
            keep_default_na=False,
            encoding="utf-8-sig",
        )
        if list(source.columns) != columns:
            raise ValueError(
                f"{file_path} has columns {list(source.columns)}; expected {columns}"
            )

        nullable = NULLABLE_COLUMNS.get(sql_table, set())
        converted_rows = []
        for row_number, row in enumerate(
            source.itertuples(index=False, name=None), start=2
        ):
            converted_row = []
            for column, value in zip(columns, row):
                if value == "":
                    if column not in nullable:
                        raise ValueError(
                            f"{file_path}, row {row_number}: {column} cannot be blank"
                        )
                    converted_row.append(None)
                    continue

                try:
                    converted_row.append(schema[column](value))
                except ValueError as error:
                    raise ValueError(
                        f"{file_path}, row {row_number}: invalid {column} value "
                        f"{value!r}"
                    ) from error
            converted_rows.append(converted_row)

        return pd.DataFrame(converted_rows, columns=columns, dtype=object)

    def upload_to_sql(self, df: pd.DataFrame, sql_table: str) -> int:
        columns = list(TABLE_SCHEMAS[sql_table])
        if list(df.columns) != columns:
            raise ValueError(
                f"DataFrame has columns {list(df.columns)}; expected {columns}"
            )
        if df.empty:
            return 0

        column_list = ", ".join(f"[{column}]" for column in columns)
        placeholders = ", ".join("?" for _ in columns)
        insert_statement = (
            f"INSERT INTO [{sql_table}] ({column_list}) VALUES ({placeholders})"
        )

        row_count = 0
        for row in df.itertuples(index=False, name=None):
            self.sql_api.execute_query(insert_statement, row)
            row_count += 1
        return row_count
