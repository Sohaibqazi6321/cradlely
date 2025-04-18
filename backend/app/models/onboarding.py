from pydantic import BaseModel, EmailStr
from typing import List, Optional
from datetime import datetime, time
from enum import Enum

class DeliveryType(str, Enum):
    VAGINAL = "vaginal"
    C_SECTION = "c_section"
    VBAC = "vbac"

class PreExistingCondition(str, Enum):
    DIABETES = "diabetes"
    PCOS = "pcos"
    DEPRESSION = "depression"
    ANXIETY = "anxiety"
    HYPERTENSION = "hypertension"
    NONE = "none"

class EmploymentStatus(str, Enum):
    FULL_TIME = "full_time"
    PART_TIME = "part_time"
    SELF_EMPLOYED = "self_employed"
    ON_LEAVE = "on_leave"
    NOT_EMPLOYED = "not_employed"

class LivingSetup(str, Enum):
    WITH_PARTNER = "with_partner"
    WITH_FAMILY = "with_family"
    SINGLE = "single"
    OTHER = "other"

class ContentFormat(str, Enum):
    TEXT = "text"
    AUDIO = "audio"
    VIDEO = "video"
    MIXED = "mixed"

class OnboardingRequest(BaseModel):
    # Personal Information
    name: str
    age: int
    timezone: str
    email: Optional[EmailStr] = None

    # Partner and Baby Information
    has_partner: bool
    baby_dob: datetime
    multiple_birth: bool = False
    number_of_babies: Optional[int] = 1

    # Delivery Information
    delivery_type: DeliveryType
    complications: Optional[List[str]] = []
    pain_level: int  # 1-10 scale
    sleep_quality: int  # 1-10 scale

    # Health Information
    pre_existing_conditions: List[PreExistingCondition] = []

    # Lifestyle Information
    employment_status: EmploymentStatus
    living_setup: LivingSetup

    # Goals and Preferences
    emotional_goals: List[str]
    recovery_goals: List[str]
    
    # Notification Preferences
    notification_tone: str = "default"
    preferred_content_format: ContentFormat = ContentFormat.MIXED
    dnd_start_time: time
    dnd_end_time: time
    
    # Optional Features
    enable_wearable_sync: bool = False
    enable_cloud_sync: bool = False

class OnboardingResponse(BaseModel):
    user_id: str
    onboarding_tags: List[str]
    recovery_profile: dict
    initial_plan_generated: bool
    support_circle_invite_sent: bool 