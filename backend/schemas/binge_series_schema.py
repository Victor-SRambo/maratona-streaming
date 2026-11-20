from typing import Literal

from pydantic import Field

from backend.schemas.production_schema import ProductionSchema


class BingeSeriesSchema(ProductionSchema):
    tipo_producao: Literal["Serie"]
    num_temporadas: int = Field(ge=0)
    num_episodios: int = Field(ge=0)
