from fastapi import APIRouter

router = APIRouter()

MOCK_ATTRACTIONS = [
    {"id": "1", "name": "Eiffel Tower",    "category": "landmark", "rating": 4.8, "entry_fee_usd": 26, "avg_visit_mins": 120, "best_time": "early morning"},
    {"id": "2", "name": "Louvre Museum",   "category": "museum",   "rating": 4.7, "entry_fee_usd": 17, "avg_visit_mins": 180, "best_time": "Wednesday evening"},
    {"id": "3", "name": "Notre-Dame",      "category": "heritage", "rating": 4.6, "entry_fee_usd": 0,  "avg_visit_mins": 60,  "best_time": "morning"},
]

@router.get("/nearby")
def get_nearby_attractions(destination: str, category: str = "all"):
    results = MOCK_ATTRACTIONS
    if category != "all":
        results = [a for a in MOCK_ATTRACTIONS if a["category"] == category]
    return {"destination": destination, "attractions": results}

@router.get("/{attraction_id}")
def get_attraction(attraction_id: str):
    for a in MOCK_ATTRACTIONS:
        if a["id"] == attraction_id:
            return a
    return {"error": "Not found"}