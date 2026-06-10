from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.api import routes, attractions, itinerary

app = FastAPI(
    title="Smart Tourist Guide API",
    description="Backend for the Smart Tourist Guide app",
    version="0.1.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(routes.router, prefix="/api/v1/routes", tags=["Routes"])
app.include_router(attractions.router, prefix="/api/v1/attractions", tags=["Attractions"])
app.include_router(itinerary.router, prefix="/api/v1/itinerary", tags=["Itinerary"])

@app.get("/")
def health_check():
    return {"status": "ok", "message": "Smart Tourist Guide API running"}