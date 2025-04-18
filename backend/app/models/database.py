from sqlalchemy import Boolean, Column, DateTime, Integer, String, ForeignKey, Time, JSON, Enum as SQLEnum
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import relationship
from datetime import datetime
from .onboarding import DeliveryType, EmploymentStatus, LivingSetup, ContentFormat

Base = declarative_base()

class User(Base):
    __tablename__ = "users"

    id = Column(String, primary_key=True)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Personal Information
    name = Column(String, nullable=False)
    age = Column(Integer, nullable=False)
    timezone = Column(String, nullable=False)
    email = Column(String, unique=True)

    # Auth fields
    hashed_password = Column(String)
    is_active = Column(Boolean, default=True)
    is_verified = Column(Boolean, default=False)
    
    # Relationships
    onboarding_profile = relationship("OnboardingProfile", back_populates="user", uselist=False)
    recovery_plan = relationship("RecoveryPlan", back_populates="user", uselist=False)
    daily_check_ins = relationship("DailyCheckIn", back_populates="user")
    completed_activities = relationship("CompletedActivity", back_populates="user")
    weekly_progress = relationship("WeeklyProgress", back_populates="user")

class OnboardingProfile(Base):
    __tablename__ = "onboarding_profiles"

    id = Column(String, primary_key=True)
    user_id = Column(String, ForeignKey("users.id"), unique=True)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)

    # Partner and Baby Information
    has_partner = Column(Boolean, nullable=False)
    baby_dob = Column(DateTime, nullable=False)
    multiple_birth = Column(Boolean, default=False)
    number_of_babies = Column(Integer, default=1)

    # Delivery Information
    delivery_type = Column(SQLEnum(DeliveryType), nullable=False)
    complications = Column(JSON)  # List of complications
    pain_level = Column(Integer)  # 1-10 scale
    sleep_quality = Column(Integer)  # 1-10 scale

    # Health Information
    pre_existing_conditions = Column(JSON)  # List of conditions

    # Lifestyle Information
    employment_status = Column(SQLEnum(EmploymentStatus), nullable=False)
    living_setup = Column(SQLEnum(LivingSetup), nullable=False)

    # Goals and Preferences
    emotional_goals = Column(JSON)  # List of goals
    recovery_goals = Column(JSON)  # List of goals

    # Notification Preferences
    notification_tone = Column(String, default="default")
    preferred_content_format = Column(SQLEnum(ContentFormat), default=ContentFormat.MIXED)
    dnd_start_time = Column(Time)
    dnd_end_time = Column(Time)

    # Optional Features
    enable_wearable_sync = Column(Boolean, default=False)
    enable_cloud_sync = Column(Boolean, default=False)

    # Generated Data
    onboarding_tags = Column(JSON)  # List of tags
    recovery_profile = Column(JSON)  # Dictionary of recovery profile data
    
    # Relationships
    user = relationship("User", back_populates="onboarding_profile") 