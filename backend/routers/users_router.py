from fastapi import APIRouter, Path

from backend.core.database import Database
from backend.schemas.profile_stats_schema import ProfileStatsSchema
from backend.schemas.production_views_schema import ProductionViewsSchema
from backend.services.query_runner import QueryRunner

router = APIRouter(
    prefix="/users",
    tags=["Users"]
)


@router.get("/{user_id}/profile-stats", response_model=list[ProfileStatsSchema])
def profile_stats(user_id: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_viewing_stats_by_user_profiles.sql", user_id
    )


@router.get("/{user_id}/most-watched-unseen", response_model=list[ProductionViewsSchema])
def most_watched_unseen(user_id: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_top_10_most_watched_unseen_by_user.sql", user_id
    )
