from fastapi import APIRouter, HTTPException, Path

from backend.core.database import Database
from backend.schemas.actor_production_schema import ActorProductionSchema
from backend.schemas.director_production_schema import DirectorProductionSchema
from backend.schemas.production_schema import ProductionSchema
from backend.services.query_runner import QueryRunner

router = APIRouter(
    prefix="/productions",
    tags=["Productions"]
)

@router.get("/favorite-genre/{profile_id}", response_model=list[ProductionSchema])
def get_favorite_genre(profile_id: int):

    if profile_id <= 0:
        raise HTTPException(
            status_code=400,
            detail="the profile ID cannot be negative"
        )

    db = Database().load_from_env()

    return QueryRunner(db).execute(
        "backend/repositories/querys/get_productions_by_profile_favorite_genre.sql", profile_id, profile_id
    )


@router.get("/actors-above-average-likes", response_model=list[ActorProductionSchema])
def productions_by_actors_above_average_likes():
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_productions_by_actors_above_average_likes.sql"
    )


@router.get("/directors-watched-by-profile/{profile_id}", response_model=list[DirectorProductionSchema])
def productions_by_directors_watched_by_profile(profile_id: int = Path(gt=0)):
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_productions_by_directors_watched_by_profile.sql", profile_id
    )
