# Handle communication with local SQL database
from dotenv import load_dotenv
import os
import pyodbc

class SQLAPI:
    def __init__(self):
        self.connection_string = self.get_connection_string() # Hard coded for this assignment
        self.connection = None

    def get_connection_string(self) -> str:
        load_dotenv()  # Load environment variables from .env file
        user = os.environ.get("sql_user", "sa")
        password = os.environ.get("sql_password")
        driver = os.environ.get("sql_driver", "ODBC Driver 18 for SQL Server")
        server = os.environ.get("sql_server", "localhost,1433")
        database = os.environ.get("sql_database", "EmployeeDB")
        return (
            f"DRIVER={{{driver}}};SERVER={server};DATABASE={database};"
            f"UID={user};PWD={password};Encrypt=no;TrustServerCertificate=yes"
        )

    def connect(self):
        if not self.connection:
            self.connection = pyodbc.connect(self.connection_string)

    def close(self):
        if self.connection:
            self.connection.close()
            self.connection = None

    def execute_query(self, query: str, params=None):
        self.connect()
        cursor = self.connection.cursor()
        if params is None:
            cursor.execute(query)
        else:
            cursor.execute(query, params)
        return cursor

    def commit(self):
        self.connection.commit()

    def rollback(self):
        self.connection.rollback()