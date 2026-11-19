from fastapi import APIRouter, Path

from backend.core.database import Database
from backend.schemas.content_schema import ContentSchema
from backend.schemas.season_schema import SeasonSchema
from backend.schemas.series_schema import SeriesSchema
from backend.services.query_runner import QueryRunner

router = APIRouter(
    prefix="/series",
    tags=["Series"]
)


@router.get("/{production_id}/seasons", response_model=list[SeasonSchema])
def series_seasons(production_id: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute("backend/repositories/querys/get_seasons_by_production_id.sql", production_id)


@router.get("/{production_id}/{numero_temporada}/contents", response_model=list[ContentSchema])
def season_contents(production_id: int = Path(gt=0), numero_temporada: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_contents_by_series_and_season.sql", production_id, numero_temporada
    )

