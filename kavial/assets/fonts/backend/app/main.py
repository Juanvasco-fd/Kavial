from fastapi import FastAPI
from app.routers import user
from app.database import engine, Base

app = FastAPI(title="Kavial API 🚀")

# Incluir routers
app.include_router(user.router)

@app.get("/")
def root():
    return {"message": "Bienvenido a la API de Kavial"}
