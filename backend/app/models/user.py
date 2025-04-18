from sqlalchemy import Column, Integer, String, Boolean, DateTime, JSON
from sqlalchemy.ext.declarative import declarative_base
from datetime import datetime

Base = declarative_base()

class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    email = Column(String, unique=True, index=True)
    hashed_password = Column(String)
    is_active = Column(Boolean, default=True)
    is_superuser = Column(Boolean, default=False)
    
    # Onboarding fields
    name = Column(String)
    age = Column(Integer)
    timezone = Column(String)
    partner_status = Column(String)
    baby_dob = Column(DateTime)
    delivery_type = Column(String)
    complications = Column(JSON)
    pain_level = Column(Integer)
    sleep_quality = Column(Integer)
    pre_existing_conditions = Column(JSON)
    is_multiple_birth = Column(Boolean)
    employment_status = Column(String)
    living_setup = Column(String)
    emotional_goals = Column(JSON)
    recovery_goals = Column(JSON)
    notification_preferences = Column(JSON)
    wearable_sync_enabled = Column(Boolean, default=False)
    
    # Recovery profile
    recovery_week = Column(Integer, default=1)
    recovery_tags = Column(JSON)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow) 