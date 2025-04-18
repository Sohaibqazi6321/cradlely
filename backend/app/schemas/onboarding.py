from pydantic import BaseModel
from typing import List, Optional
from datetime import datetime

class OnboardingData(BaseModel):
    name: str
    age: int
    timezone: str
    partner_status: str
    baby_dob: datetime
    delivery_type: str
    complications: Optional[List[str]] = None
    pain_level: int
    sleep_quality: int
    pre_existing_conditions: Optional[List[str]] = None
    is_multiple_birth: bool
    employment_status: str
    living_setup: str
    emotional_goals: List[str]
    recovery_goals: List[str]
    notification_preferences: dict
    wearable_sync_enabled: bool = False

class OnboardingResponse(BaseModel):
    message: str
    recovery_tags: List[str]
    next_steps: List[str] 