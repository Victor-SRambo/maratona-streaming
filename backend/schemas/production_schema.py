
from datetime import date
from typing import Literal

from pydantic import BaseModel, Field

class ProductionSchema(BaseModel):
    id_producao: int
    nome_producao: str = Field(max_length=150)
    tipo_producao: Literal["Serie", "Filme", "Especial", "MiniSerie"]
    data_lancamento: date
    curtidas: int = Field(ge=0)
