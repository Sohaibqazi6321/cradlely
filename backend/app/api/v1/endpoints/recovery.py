from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from typing import List, Dict, Optional
import uuid
from datetime import datetime, date

from app.core.database import get_db
from app.models.recovery import (
    RecoveryPlan as RecoveryPlanSchema, 
    DailyActivity as DailyActivitySchema,
    DailyCheckIn as DailyCheckInSchema,
    CompletedActivity as CompletedActivitySchema,
    ContentItem as ContentItemSchema,
    WeeklyProgress as WeeklyProgressSchema
)
from app.models.database import User, OnboardingProfile
from app.models.database_recovery import (
    RecoveryPlan, 
    DailyActivity, 
    DailyCheckIn, 
    CompletedActivity, 
    ContentItem, 
    WeeklyProgress
)
from app.services.recovery import (
    generate_initial_recovery_plan,
    update_recovery_plan,
    process_daily_check_in
)

router = APIRouter()

@router.get("/plan", response_model=Dict)
async def get_recovery_plan(
    user_id: str,
    db: Session = Depends(get_db)
):
    """
    Get the user's recovery plan with personalized activities
    """
    user = db.query(User).filter(User.id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    
    # Get or create recovery plan
    recovery_plan = db.query(RecoveryPlan).filter(RecoveryPlan.user_id == user_id).first()
    onboarding_profile = db.query(OnboardingProfile).filter(OnboardingProfile.user_id == user_id).first()
    
    if not onboarding_profile:
        raise HTTPException(status_code=400, detail="Onboarding must be completed first")
    
    if not recovery_plan:
        # Generate new recovery plan
        recovery_plan = generate_initial_recovery_plan(db, user_id, onboarding_profile)
        db.add(recovery_plan)
        db.commit()
        db.refresh(recovery_plan)
    else:
        # Check if recovery plan needs updates
        last_updated = recovery_plan.last_updated
        days_since_update = (datetime.now() - last_updated).days
        
        if days_since_update >= 1:
            recovery_plan = update_recovery_plan(db, recovery_plan, onboarding_profile)
            db.add(recovery_plan)
            db.commit()
            db.refresh(recovery_plan)
    
    # Format response
    response = {
        "user_id": user_id,
        "weeks_postpartum": recovery_plan.weeks_postpartum,
        "days_postpartum": recovery_plan.days_postpartum,
        "current_phase": recovery_plan.current_phase.value,
        "daily_activities": recovery_plan.daily_activities,
        "recommended_content": recovery_plan.recommended_content,
        "custom_recommendations": recovery_plan.custom_recommendations,
        "pace": recovery_plan.pace,
        "next_milestone": recovery_plan.next_milestone,
        "alert_flags": recovery_plan.alert_flags
    }
    
    return response

@router.get("/activities", response_model=List[Dict])
async def get_activities(
    user_id: str,
    day: Optional[str] = None,
    db: Session = Depends(get_db)
):
    """
    Get daily activities for the user
    """
    # Verify user and recovery plan exist
    recovery_plan = db.query(RecoveryPlan).filter(RecoveryPlan.user_id == user_id).first()
    if not recovery_plan:
        raise HTTPException(status_code=404, detail="Recovery plan not found")
    
    # Get activities for the specified day or all days
    daily_activities = recovery_plan.daily_activities
    
    if day and day in daily_activities:
        activity_ids = daily_activities[day]
    elif day:
        raise HTTPException(status_code=404, detail=f"Day '{day}' not found in activity plan")
    else:
        # Flatten all activities for all days
        activity_ids = []
        for day_activities in daily_activities.values():
            activity_ids.extend(day_activities)
        
        # Remove duplicates
        activity_ids = list(set(activity_ids))
    
    # Query activity details
    activities = db.query(DailyActivity).filter(DailyActivity.id.in_(activity_ids)).all()
    
    # Format response
    result = []
    for activity in activities:
        result.append({
            "id": activity.id,
            "title": activity.title,
            "description": activity.description,
            "activity_type": activity.activity_type.value,
            "duration_minutes": activity.duration_minutes,
            "time_of_day": activity.time_of_day,
            "video_url": activity.video_url,
            "image_url": activity.image_url,
            "repetitions": activity.repetitions
        })
    
    return result

@router.post("/check-in", response_model=Dict)
async def submit_daily_check_in(
    check_in: DailyCheckInSchema,
    db: Session = Depends(get_db)
):
    """
    Submit daily check-in with mood, symptoms, and activity completion
    """
    # Verify user exists
    user = db.query(User).filter(User.id == check_in.user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    
    # Get recovery plan
    recovery_plan = db.query(RecoveryPlan).filter(RecoveryPlan.user_id == check_in.user_id).first()
    if not recovery_plan:
        raise HTTPException(status_code=404, detail="Recovery plan not found")
    
    # Create daily check-in record
    db_check_in = DailyCheckIn(
        id=str(uuid.uuid4()),
        user_id=check_in.user_id,
        recovery_plan_id=recovery_plan.id,
        date=check_in.date,
        timestamp=check_in.timestamp,
        mood=check_in.mood,
        energy=check_in.energy,
        pain=check_in.pain,
        pain_locations=check_in.pain_locations,
        sleep_quality=check_in.sleep_quality,
        sleep_hours=check_in.sleep_hours,
        symptoms=check_in.symptoms,
        notes=check_in.notes,
        hydration_glasses=check_in.hydration_glasses,
        completed_activities=check_in.completed_activities,
        step_count=check_in.step_count,
        heart_rate_variability=check_in.heart_rate_variability
    )
    
    db.add(db_check_in)
    
    # Process check-in data for recommendations
    check_in_dict = {
        "mood": check_in.mood,
        "energy": check_in.energy,
        "pain": check_in.pain,
        "sleep_quality": check_in.sleep_quality,
        "sleep_hours": check_in.sleep_hours,
        "hydration_glasses": check_in.hydration_glasses,
        "symptoms": check_in.symptoms
    }
    
    recommendations = process_daily_check_in(db, check_in.user_id, check_in_dict)
    
    # Record completed activities
    for activity_id in check_in.completed_activities:
        completed_activity = CompletedActivity(
            id=str(uuid.uuid4()),
            user_id=check_in.user_id,
            activity_id=activity_id,
            date=check_in.date,
            timestamp=check_in.timestamp,
            status="completed"
        )
        db.add(completed_activity)
    
    try:
        db.commit()
        db.refresh(db_check_in)
    except Exception as e:
        db.rollback()
        raise HTTPException(status_code=400, detail=str(e))
    
    return {
        "id": db_check_in.id,
        "date": db_check_in.date,
        "recommendations": recommendations
    }

@router.get("/content", response_model=List[Dict])
async def get_recommended_content(
    user_id: str,
    limit: int = Query(10, ge=1, le=50),
    db: Session = Depends(get_db)
):
    """
    Get recommended content for the user
    """
    # Verify user and recovery plan exist
    recovery_plan = db.query(RecoveryPlan).filter(RecoveryPlan.user_id == user_id).first()
    if not recovery_plan:
        raise HTTPException(status_code=404, detail="Recovery plan not found")
    
    # Get content IDs from recovery plan
    content_ids = recovery_plan.recommended_content or []
    
    # Query content details
    content_items = db.query(ContentItem).filter(ContentItem.id.in_(content_ids)).limit(limit).all()
    
    # Format response
    result = []
    for item in content_items:
        result.append({
            "id": item.id,
            "title": item.title,
            "description": item.description,
            "content_type": item.content_type.value,
            "url": item.url,
            "thumbnail_url": item.thumbnail_url,
            "duration_minutes": item.duration_minutes,
            "expert_reviewed": item.expert_reviewed
        })
    
    return result

@router.get("/progress", response_model=Dict)
async def get_weekly_progress(
    user_id: str,
    week: Optional[int] = None,
    db: Session = Depends(get_db)
):
    """
    Get user's weekly progress report
    """
    # Verify user exists
    user = db.query(User).filter(User.id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    
    # Query weekly progress
    if week:
        progress = db.query(WeeklyProgress).filter(
            WeeklyProgress.user_id == user_id,
            WeeklyProgress.week_number == week
        ).first()
        
        if not progress:
            raise HTTPException(status_code=404, detail=f"No progress data for week {week}")
    else:
        # Get the most recent weekly progress
        progress = db.query(WeeklyProgress).filter(
            WeeklyProgress.user_id == user_id
        ).order_by(WeeklyProgress.week_number.desc()).first()
        
        if not progress:
            raise HTTPException(status_code=404, detail="No progress data found")
    
    # Format response
    result = {
        "user_id": progress.user_id,
        "week_number": progress.week_number,
        "start_date": progress.start_date,
        "end_date": progress.end_date,
        "completion_rate": progress.completion_rate,
        "mood_trend": progress.mood_trend,
        "energy_trend": progress.energy_trend,
        "pain_trend": progress.pain_trend,
        "sleep_trend": progress.sleep_trend,
        "notable_symptoms": progress.notable_symptoms,
        "achievements": progress.achievements,
        "hydration_average": progress.hydration_average,
        "steps_average": progress.steps_average,
        "suggested_adjustments": progress.suggested_adjustments,
        "next_week_focus": progress.next_week_focus,
        "custom_message": progress.custom_message
    }
    
    return result 