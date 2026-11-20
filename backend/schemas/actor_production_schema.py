from datetime import date

from pydantic import Field

from backend.schemas.production_schema import ProductionSchema


class ActorProductionSchema(ProductionSchema):
    id_ator: int
    nome: str = Field(max_length=120)
    data_nascimento: date
