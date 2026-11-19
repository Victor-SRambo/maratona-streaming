from fastapi import APIRouter, Path

from backend.core.database import Database
from backend.schemas.movie_schema import MovieSchema
from backend.schemas.content_schema import ContentSchema
from backend.services.query_runner import QueryRunner

router = APIRouter(
    prefix="/movies",
    tags=["Movies"]
)

@router.get("/top-10", response_model=list[MovieSchema])
def top_10_movies():
    db = Database().load_from_env()
    return QueryRunner(db).execute("backend/repositories/querys/get_top_10_most_watched_movies.sql")


@router.get("/{production_id}/content", response_model=list[ContentSchema])
def movie_content(production_id: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute("backend/repositories/querys/get_content_by_production_id.sql", production_id)
