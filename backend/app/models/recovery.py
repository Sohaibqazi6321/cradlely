from datetime import datetime, date

from sqlalchemy import Column, Integer, String, DateTime, JSON, ForeignKey, Boolean
from sqlalchemy.orm import relationship
from app.models.user import Base
from pydantic import BaseModel
from typing import List, Dict, Optional
from enum import Enum

class MoodLevel(str, Enum):
    VERY_LOW = "very_low"
    LOW = "low"
    NEUTRAL = "neutral" 
    GOOD = "good"
    GREAT = "great"

class EnergyLevel(str, Enum):
    EXHAUSTED = "exhausted"
    TIRED = "tired"
    MODERATE = "moderate"
    ENERGETIC = "energetic"
    VERY_ENERGETIC = "very_energetic"

class PainLevel(str, Enum):
    NONE = "none"
    MILD = "mild"
    MODERATE = "moderate"
    SEVERE = "severe"
    EXTREME = "extreme"

class SleepQuality(str, Enum):
    VERY_POOR = "very_poor"
    POOR = "poor"
    FAIR = "fair"
    GOOD = "good"
    EXCELLENT = "excellent"

class RecoveryPhase(str, Enum):
    WEEK_1 = "week_1"  # 0-7 days postpartum
    WEEK_2 = "week_2"  # 8-14 days
    WEEK_3_4 = "week_3_4"  # 15-28 days
    MONTH_2 = "month_2"  # 29-60 days
    MONTH_3 = "month_3"  # 61-90 days
    MONTH_4_6 = "month_4_6"  # 91-180 days
    MONTH_7_12 = "month_7_12"  # 181-365 days

class ActivityStatus(str, Enum):
    COMPLETED = "completed"
    SKIPPED = "skipped"
    PENDING = "pending"

class ActivityType(str, Enum):
    HYDRATION = "hydration"
    PELVIC_FLOOR = "pelvic_floor"
    BREATHING = "breathing"
    STRETCHING = "stretching"
    WALKING = "walking"
    NUTRITION = "nutrition"
    REST = "rest"
    SELF_CARE = "self_care"
    SOCIAL = "social"

class ContentType(str, Enum):
    VIDEO = "video"
    AUDIO = "audio"
    ARTICLE = "article"
    INFOGRAPHIC = "infographic"
    EXERCISE = "exercise"

class RecoveryPlan(BaseModel):
    user_id: str
    current_phase: RecoveryPhase
    start_date: date
    last_updated: datetime
    weeks_postpartum: int
    days_postpartum: int
    daily_activities: Dict[str, List[str]]  # Map of day -> list of activity IDs
    recommended_content: List[str]  # Content IDs
    custom_recommendations: List[str]
    alert_flags: List[str]
    pace: str  # "standard", "gradual", "slow"
    next_milestone: Optional[str] = None

class DailyActivity(BaseModel):
    id: str
    user_id: str
    activity_type: ActivityType
    title: str
    description: str
    duration_minutes: int
    time_of_day: Optional[str] = None  # "morning", "afternoon", "evening"
    repetitions: Optional[int] = None
    video_url: Optional[str] = None
    image_url: Optional[str] = None
    recovery_phases: List[RecoveryPhase]  # In which phases is this activity recommended
    conditions: List[str]  # Tags for which conditions this is helpful for

class DailyCheckIn(BaseModel):
    id: str
    user_id: str
    date: date
    timestamp: datetime
    mood: MoodLevel
    energy: EnergyLevel
    pain: PainLevel
    pain_locations: Optional[List[str]] = None
    sleep_quality: SleepQuality
    sleep_hours: float
    symptoms: List[str]
    notes: Optional[str] = None
    hydration_glasses: int
    completed_activities: List[str]  # Activity IDs
    step_count: Optional[int] = None  # From wearable
    heart_rate_variability: Optional[float] = None  # From wearable

class CompletedActivity(BaseModel):
    id: str
    user_id: str
    activity_id: str
    date: date
    timestamp: datetime
    status: ActivityStatus
    duration_minutes: Optional[int] = None
    notes: Optional[str] = None
    pain_during: Optional[bool] = None
    difficulty_level: Optional[int] = None  # 1-5

class ContentItem(BaseModel):
    id: str
    title: str
    description: str
    content_type: ContentType
    url: str
    thumbnail_url: Optional[str] = None
    duration_minutes: Optional[int] = None
    tags: List[str]
    recovery_phases: List[RecoveryPhase]
    conditions: List[str]
    created_at: datetime
    expert_reviewed: bool = False
    expert_name: Optional[str] = None

class WeeklyProgress(BaseModel):
    user_id: str
    week_number: int
    start_date: date
    end_date: date
    completion_rate: float  # 0-1
    mood_trend: str  # "improving", "stable", "declining"
    energy_trend: str
    pain_trend: str
    sleep_trend: str
    notable_symptoms: List[str]
    achievements: List[str]
    hydration_average: float
    steps_average: Optional[float] = None
    suggested_adjustments: List[str]
    next_week_focus: List[str]
    custom_message: Optional[str] = None

class RecoveryLog(Base):
    __tablename__ = "recovery_logs"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"))
    date = Column(DateTime, default=datetime.utcnow)
    
    # Daily metrics
    hydration_level = Column(Integer)  # 1-5 scale
    nap_duration = Column(Integer)  # in minutes
    mood_rating = Column(Integer)  # 1-5 scale
    symptoms = Column(JSON)  # List of symptoms and severity
    pelvic_floor_exercises = Column(Boolean)
    
    # Progress tracking
    completed_tasks = Column(JSON)  # List of completed recovery tasks
    notes = Column(String)
    
    # Relationship
    user = relationship("User", back_populates="recovery_logs") 