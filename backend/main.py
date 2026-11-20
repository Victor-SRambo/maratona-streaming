

from fastapi import FastAPI
from backend.routers import (
    movies_router,
    producers_router,
    productions_router,
    series_router,
    users_router,
)


app = FastAPI()
app.include_router(movies_router.router)
app.include_router(productions_router.router)
app.include_router(series_router.router)
app.include_router(producers_router.router)
app.include_router(users_router.router)

