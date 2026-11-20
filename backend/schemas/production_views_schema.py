from pydantic import Field

from backend.schemas.production_schema import ProductionSchema


class ProductionViewsSchema(ProductionSchema):
    num_visualizacoes: int = Field(ge=0)
