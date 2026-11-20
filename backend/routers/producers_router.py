from fastapi import APIRouter

from backend.core.database import Database
from backend.schemas.producer_schema import ProducerSchema
from backend.services.query_runner import QueryRunner

router = APIRouter(
    prefix="/producers",
    tags=["Producers"]
)


@router.get("/no-production-below-average-likes", response_model=list[ProducerSchema])
def producers_without_productions_below_average_likes():
    db = Database().load_from_env()
    return QueryRunner(db).execute(
        "backend/repositories/querys/get_producers_without_productions_below_average_likes.sql"
    )
