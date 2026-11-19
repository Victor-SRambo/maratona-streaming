import psycopg
import os
from dotenv import load_dotenv

class Database:
    def __init__(
        self,
        host: str | None = None,
        port: int | None = None,
        dbname: str | None = None,
        user: str | None = None,
        password: str | None = None
    ):
        self.host = host
        self.port = port
        self.dbname = dbname
        self.user = user
        self.password = password

    def load_from_env(self):
        load_dotenv()

        variables = {
            "DB_HOST": os.getenv("DB_HOST"),
            "DB_PORT": os.getenv("DB_PORT"),
            "DB_NAME": os.getenv("DB_NAME"),
            "DB_USER": os.getenv("DB_USER"),
            "DB_PASSWORD": os.getenv("DB_PASSWORD")
        }

        for name, value in variables.items():
            if value is None:
                raise ValueError(f"Variável de ambiente ausente: {name}")

        try:
            port = int(variables["DB_PORT"])
        except ValueError:
            raise ValueError("DB_PORT deve ser um número inteiro")

        self.host = variables["DB_HOST"]
        self.port = port
        self.dbname = variables["DB_NAME"]
        self.user = variables["DB_USER"]
        self.password = variables["DB_PASSWORD"]

        return self


    def get_connection(self):
        if not (self.host and self.port and self.dbname and self.user):
            raise ValueError("Parâmetros de conexão inválidos")

        return psycopg.connect(
            host=self.host,
            port=self.port,
            dbname=self.dbname,
            user=self.user,
            password=self.password
        )




