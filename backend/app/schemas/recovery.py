from pydantic import BaseModel
from typing import List, Dict, Optional
from datetime import datetime

class DailyLog(BaseModel):
    hydration_level: int
    nap_duration: int
    mood_rating: int
    symptoms: Dict[str, int]  # symptom: severity (1-5)
    pelvic_floor_exercises: bool
    completed_tasks: List[str]
    notes: Optional[str] = None

class RecoveryWeekResponse(BaseModel):
    week_number: int
    weekly_focus: str
    daily_checklist: Dict[str, List[str]]
    content_recommendations: List[Dict[str, str]] 