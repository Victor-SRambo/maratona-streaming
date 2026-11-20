from fastapi import APIRouter, Path

from backend.core.database import Database
from backend.schemas.binge_series_schema import BingeSeriesSchema
from backend.schemas.content_schema import ContentSchema
from backend.schemas.season_schema import SeasonSchema
from backend.schemas.production_schema import ProductionSchema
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


@router.get("/binge-worthy", response_model=list[BingeSeriesSchema])
def binge_worthy_series():
    db = Database().load_from_env()
    return QueryRunner(db).execute("backend/repositories/querys/get_top_10_binge_worthy_series.sql")


@router.get("/short-episodes", response_model=list[ProductionSchema])
def series_with_short_episodes():
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_series_with_all_episodes_under_30_minutes.sql"
    )
