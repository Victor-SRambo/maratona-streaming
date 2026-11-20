from pydantic import BaseModel, Field


class ProducerSchema(BaseModel):
    id_produtora: int
    nome: str = Field(max_length=120)
    ano_criacao: int = Field(gt=1800)
