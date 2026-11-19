from typing import Literal

from pydantic import Field

from backend.schemas.production_schema import ProductionSchema


class SeriesSchema(ProductionSchema):
    tipo_producao: Literal["Serie", "MiniSerie"]
    num_visualizacoes: int = Field(ge=0)
