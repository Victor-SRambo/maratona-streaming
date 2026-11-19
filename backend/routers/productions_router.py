from fastapi import APIRouter
from fastapi import HTTPException

from backend.core.database import Database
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
