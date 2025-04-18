from sqlalchemy import Boolean, Column, DateTime, Integer, String, ForeignKey, Float, Date, Time, JSON, Enum as SQLEnum, Text
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import relationship
from datetime import datetime, date
from app.models.database import Base
from app.models.recovery import ActivityType, RecoveryPhase, MoodLevel, EnergyLevel, PainLevel, SleepQuality, ActivityStatus, ContentType

class RecoveryPlan(Base):
    __tablename__ = "recovery_plans"

    id = Column(String, primary_key=True)
    user_id = Column(String, ForeignKey("users.id"))
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    current_phase = Column(SQLEnum(RecoveryPhase), nullable=False)
    start_date = Column(Date, nullable=False)
    last_updated = Column(DateTime, nullable=False)
    weeks_postpartum = Column(Integer, nullable=False)
    days_postpartum = Column(Integer, nullable=False)
    
    daily_activities = Column(JSON)  # Map of day -> list of activity IDs
    recommended_content = Column(JSON)  # List of content IDs
    custom_recommendations = Column(JSON)  # List of strings
    alert_flags = Column(JSON)  # List of strings
    pace = Column(String, nullable=False)  # "standard", "gradual", "slow"
    next_milestone = Column(String)
    
    # Relationships
    user = relationship("User", back_populates="recovery_plan")
    daily_check_ins = relationship("DailyCheckIn", back_populates="recovery_plan")

class DailyActivity(Base):
    __tablename__ = "daily_activities"

    id = Column(String, primary_key=True)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    activity_type = Column(SQLEnum(ActivityType), nullable=False)
    title = Column(String, nullable=False)
    description = Column(Text, nullable=False)
    duration_minutes = Column(Integer, nullable=False)
    time_of_day = Column(String)  # "morning", "afternoon", "evening"
    repetitions = Column(Integer)
    video_url = Column(String)
    image_url = Column(String)
    
    recovery_phases = Column(JSON)  # List of RecoveryPhase values
    conditions = Column(JSON)  # List of condition tags
    
    # Relationships
    completed_activities = relationship("CompletedActivity", back_populates="activity")

class DailyCheckIn(Base):
    __tablename__ = "daily_check_ins"

    id = Column(String, primary_key=True)
    user_id = Column(String, ForeignKey("users.id"))
    recovery_plan_id = Column(String, ForeignKey("recovery_plans.id"))
    date = Column(Date, nullable=False)
    timestamp = Column(DateTime, default=datetime.utcnow)
    
    mood = Column(SQLEnum(MoodLevel), nullable=False)
    energy = Column(SQLEnum(EnergyLevel), nullable=False)
    pain = Column(SQLEnum(PainLevel), nullable=False)
    pain_locations = Column(JSON)  # List of strings
    sleep_quality = Column(SQLEnum(SleepQuality), nullable=False)
    sleep_hours = Column(Float, nullable=False)
    
    symptoms = Column(JSON)  # List of strings
    notes = Column(Text)
    hydration_glasses = Column(Integer, default=0)
    
    completed_activities = Column(JSON)  # List of activity IDs
    step_count = Column(Integer)  # From wearable
    heart_rate_variability = Column(Float)  # From wearable
    
    # Relationships
    user = relationship("User", back_populates="daily_check_ins")
    recovery_plan = relationship("RecoveryPlan", back_populates="daily_check_ins")

class CompletedActivity(Base):
    __tablename__ = "completed_activities"

    id = Column(String, primary_key=True)
    user_id = Column(String, ForeignKey("users.id"))
    activity_id = Column(String, ForeignKey("daily_activities.id"))
    date = Column(Date, nullable=False)
    timestamp = Column(DateTime, default=datetime.utcnow)
    
    status = Column(SQLEnum(ActivityStatus), nullable=False)
    duration_minutes = Column(Integer)
    notes = Column(Text)
    pain_during = Column(Boolean)
    difficulty_level = Column(Integer)  # 1-5
    
    # Relationships
    user = relationship("User", back_populates="completed_activities")
    activity = relationship("DailyActivity", back_populates="completed_activities")

class ContentItem(Base):
    __tablename__ = "content_items"

    id = Column(String, primary_key=True)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    title = Column(String, nullable=False)
    description = Column(Text, nullable=False)
    content_type = Column(SQLEnum(ContentType), nullable=False)
    url = Column(String, nullable=False)
    thumbnail_url = Column(String)
    duration_minutes = Column(Integer)
    
    tags = Column(JSON)  # List of strings
    recovery_phases = Column(JSON)  # List of RecoveryPhase values
    conditions = Column(JSON)  # List of strings
    
    expert_reviewed = Column(Boolean, default=False)
    expert_name = Column(String)

class WeeklyProgress(Base):
    __tablename__ = "weekly_progress"

    id = Column(String, primary_key=True)
    user_id = Column(String, ForeignKey("users.id"))
    created_at = Column(DateTime, default=datetime.utcnow)
    
    week_number = Column(Integer, nullable=False)
    start_date = Column(Date, nullable=False)
    end_date = Column(Date, nullable=False)
    
    completion_rate = Column(Float, nullable=False)  # 0-1
    mood_trend = Column(String, nullable=False)  # "improving", "stable", "declining"
    energy_trend = Column(String, nullable=False)
    pain_trend = Column(String, nullable=False)
    sleep_trend = Column(String, nullable=False)
    
    notable_symptoms = Column(JSON)  # List of strings
    achievements = Column(JSON)  # List of strings
    hydration_average = Column(Float, nullable=False)
    steps_average = Column(Float)
    
    suggested_adjustments = Column(JSON)  # List of strings
    next_week_focus = Column(JSON)  # List of strings
    custom_message = Column(Text)
    
    # Relationships
    user = relationship("User", back_populates="weekly_progress") 