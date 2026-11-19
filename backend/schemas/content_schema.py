from pydantic import BaseModel, Field


class ContentSchema(BaseModel):
    id_conteudo: int
    id_producao: int | None
    id_temporada: int | None
    numero_episodio: int | None = Field(gt=0)
    nome_conteudo: str = Field(max_length=150)
    duracao_minutos: int = Field(gt=0)
    path_video: str = Field(max_length=255)
