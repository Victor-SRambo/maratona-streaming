
from pathlib import Path
from psycopg.rows import dict_row
from backend.core.database import Database


class QueryRunner:
    def __init__(self, database: Database):
        self.database = database

    def execute(self, path: str, *params):
        sql = Path(path).read_text(encoding="utf-8")

        with self.database.get_connection() as conn:
            with conn.cursor(row_factory=dict_row) as cursor:
                cursor.execute(sql, params)
                return cursor.fetchall()
