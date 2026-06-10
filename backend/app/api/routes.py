from fastapi import APIRouter

router = APIRouter()

@router.post("/plan")
def plan_route(origin: str, destination: str, mode: str = "fastest"):
    # Placeholder — real routing logic goes here later
    return {
        "origin": origin,
        "destination": destination,
        "mode": mode,
        "options": [
            {"type": "fastest", "duration_mins": 45, "cost_usd": 12.0, "transport": "bus"},
            {"type": "cheapest", "duration_mins": 90, "cost_usd": 3.0, "transport": "walk+metro"},
            {"type": "scenic",   "duration_mins": 70, "cost_usd": 8.0, "transport": "train"},
        ]
    }