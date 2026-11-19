from pydantic import BaseModel, Field


class SeasonSchema(BaseModel):
    id_temporada: int
    id_producao: int
    num_eps_temporada: int = Field(gt=0)
    numero_temporada: int = Field(gt=0)
