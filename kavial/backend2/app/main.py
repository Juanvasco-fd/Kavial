from fastapi import FastAPI
from app.database import engine, Base
from app.routers import user
from app import models


# Crear tablas
Base.metadata.create_all(bind=engine)

app = FastAPI()

# Aquí se incluye el router
app.include_router(user.router)
