from pydantic import BaseModel, Field


class ProfileStatsSchema(BaseModel):
    id_perfil: int
    nome_perfil: str = Field(max_length=50)
    num_visualizacoes: int = Field(ge=0)
    conteudos_distintos: int = Field(ge=0)
    tempo_total_assistido: int = Field(ge=0)
