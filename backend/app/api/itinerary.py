from fastapi import APIRouter
from pydantic import BaseModel

router = APIRouter()

class ItineraryRequest(BaseModel):
    destination: str
    days: int
    budget_tier: str = "mid"   # budget / mid / luxury
    trip_type: str = "solo"    # solo / family / couple / adventure

@router.post("/generate")
def generate_itinerary(req: ItineraryRequest):
    # Placeholder — Claude AI integration goes here in Phase 2
    days = []
    for day in range(1, req.days + 1):
        days.append({
            "day": day,
            "theme": f"Day {day} in {req.destination}",
            "items": [
                {"time": "09:00", "activity": "Breakfast at local café",     "cost_usd": 10},
                {"time": "10:30", "activity": "Visit main landmark",          "cost_usd": 20},
                {"time": "13:00", "activity": "Lunch at market",              "cost_usd": 15},
                {"time": "15:00", "activity": "Museum or cultural site",      "cost_usd": 17},
                {"time": "19:00", "activity": "Dinner at recommended restaurant", "cost_usd": 30},
            ]
        })
    return {
        "destination": req.destination,
        "days": req.days,
        "budget_tier": req.budget_tier,
        "itinerary": days,
        "estimated_total_usd": req.days * 92
    }