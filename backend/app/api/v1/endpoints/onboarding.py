from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
import uuid

from app.models.onboarding import OnboardingRequest, OnboardingResponse
from app.models.database import User, OnboardingProfile
from app.core.database import get_db
from app.services.onboarding import generate_onboarding_tags, generate_recovery_profile

router = APIRouter()

@router.post("/submit", response_model=OnboardingResponse)
async def submit_onboarding(
    onboarding_data: OnboardingRequest,
    db: Session = Depends(get_db)
):
    """
    Submit onboarding information for a new user.
    
    This endpoint:
    1. Creates a new user record
    2. Stores their onboarding profile
    3. Generates onboarding tags
    4. Creates initial recovery profile
    5. Sets up notification preferences
    """
    
    # Create new user
    user = User(
        id=str(uuid.uuid4()),
        name=onboarding_data.name,
        age=onboarding_data.age,
        timezone=onboarding_data.timezone,
        email=onboarding_data.email
    )
    db.add(user)
    
    # Generate onboarding tags based on user input
    onboarding_tags = generate_onboarding_tags(onboarding_data)
    
    # Generate initial recovery profile
    recovery_profile = generate_recovery_profile(onboarding_data)
    
    # Create onboarding profile
    onboarding_profile = OnboardingProfile(
        id=str(uuid.uuid4()),
        user_id=user.id,
        has_partner=onboarding_data.has_partner,
        baby_dob=onboarding_data.baby_dob,
        multiple_birth=onboarding_data.multiple_birth,
        number_of_babies=onboarding_data.number_of_babies,
        delivery_type=onboarding_data.delivery_type,
        complications=onboarding_data.complications,
        pain_level=onboarding_data.pain_level,
        sleep_quality=onboarding_data.sleep_quality,
        pre_existing_conditions=onboarding_data.pre_existing_conditions,
        employment_status=onboarding_data.employment_status,
        living_setup=onboarding_data.living_setup,
        emotional_goals=onboarding_data.emotional_goals,
        recovery_goals=onboarding_data.recovery_goals,
        notification_tone=onboarding_data.notification_tone,
        preferred_content_format=onboarding_data.preferred_content_format,
        dnd_start_time=onboarding_data.dnd_start_time,
        dnd_end_time=onboarding_data.dnd_end_time,
        enable_wearable_sync=onboarding_data.enable_wearable_sync,
        enable_cloud_sync=onboarding_data.enable_cloud_sync,
        onboarding_tags=onboarding_tags,
        recovery_profile=recovery_profile
    )
    db.add(onboarding_profile)
    
    try:
        db.commit()
        db.refresh(user)
        db.refresh(onboarding_profile)
    except Exception as e:
        db.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    
    return OnboardingResponse(
        user_id=user.id,
        onboarding_tags=onboarding_tags,
        recovery_profile=recovery_profile,
        initial_plan_generated=True,
        support_circle_invite_sent=False  # This would be handled by a background task
    ) 