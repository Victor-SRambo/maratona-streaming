from typing import Literal

from pydantic import BaseModel, Field
from datetime import date

class MovieSchema(BaseModel):
    id_producao: int
    nome_producao: str = Field(max_length=150)
    tipo_producao: Literal["Filme", "Especial"]
    data_lancamento: date
    curtidas: int = Field(ge=0)
    num_visualizacoes: int = Field(ge=0)