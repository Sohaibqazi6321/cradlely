from typing import List, Dict, Optional
from datetime import datetime, date, timedelta
import uuid
from sqlalchemy.orm import Session

from app.models.recovery import RecoveryPhase
from app.models.onboarding import OnboardingRequest, DeliveryType, PreExistingCondition
from app.models.database_recovery import RecoveryPlan, DailyActivity, ContentItem
from app.models.database import User, OnboardingProfile

def calculate_postpartum_period(baby_dob: datetime) -> Dict:
    """
    Calculate weeks and days postpartum based on baby's date of birth
    """
    today = datetime.now().date()
    birth_date = baby_dob.date()
    
    days_postpartum = (today - birth_date).days
    weeks_postpartum = days_postpartum // 7
    
    return {
        "days_postpartum": days_postpartum,
        "weeks_postpartum": weeks_postpartum
    }

def determine_recovery_phase(days_postpartum: int) -> RecoveryPhase:
    """
    Determine the current recovery phase based on days postpartum
    """
    if days_postpartum <= 7:
        return RecoveryPhase.WEEK_1
    elif days_postpartum <= 14:
        return RecoveryPhase.WEEK_2
    elif days_postpartum <= 28:
        return RecoveryPhase.WEEK_3_4
    elif days_postpartum <= 60:
        return RecoveryPhase.MONTH_2
    elif days_postpartum <= 90:
        return RecoveryPhase.MONTH_3
    elif days_postpartum <= 180:
        return RecoveryPhase.MONTH_4_6
    else:
        return RecoveryPhase.MONTH_7_12

def determine_recovery_pace(onboarding_profile: OnboardingProfile) -> str:
    """
    Determine recovery pace based on user's onboarding profile
    """
    # Start with standard pace
    pace = "standard"
    
    # Check if there are factors that would require a more gradual approach
    if onboarding_profile.delivery_type == DeliveryType.C_SECTION:
        pace = "gradual"
    
    if onboarding_profile.complications and len(onboarding_profile.complications) > 0:
        pace = "gradual"
    
    if onboarding_profile.multiple_birth:
        pace = "gradual"
    
    # Check for pre-existing conditions that might require a slower approach
    pre_existing_conditions = onboarding_profile.pre_existing_conditions or []
    high_risk_conditions = ["depression", "anxiety", "diabetes", "hypertension"]
    
    if any(condition in pre_existing_conditions for condition in high_risk_conditions):
        pace = "gradual"
    
    # If multiple high-risk factors, recommend slow pace
    high_risk_count = 0
    if onboarding_profile.delivery_type == DeliveryType.C_SECTION:
        high_risk_count += 1
    if onboarding_profile.complications and len(onboarding_profile.complications) > 0:
        high_risk_count += 1
    if onboarding_profile.multiple_birth:
        high_risk_count += 1
    if any(condition in pre_existing_conditions for condition in high_risk_conditions):
        high_risk_count += 1
    
    if high_risk_count >= 2:
        pace = "slow"
    
    return pace

def get_appropriate_activities(
    db: Session, 
    recovery_phase: RecoveryPhase, 
    onboarding_tags: List[str],
    pace: str
) -> List[str]:
    """
    Retrieve appropriate activities for the user based on their recovery phase and profile
    """
    # Query for activities appropriate for this phase
    activities = db.query(DailyActivity).all()
    
    # Filter activities based on recovery phase, tags, and pace
    appropriate_activities = []
    
    for activity in activities:
        activity_phases = activity.recovery_phases or []
        activity_conditions = activity.conditions or []
        
        # Check if activity is appropriate for current phase
        if recovery_phase.value not in activity_phases:
            continue
        
        # Check if activity addresses any of the user's conditions/tags
        matching_tags = set(activity_conditions).intersection(set(onboarding_tags))
        if not matching_tags and len(activity_conditions) > 0:
            continue
        
        appropriate_activities.append(activity.id)
    
    # Adjust number of activities based on pace
    if pace == "gradual":
        # Reduce activities by ~20%
        appropriate_activities = appropriate_activities[:int(len(appropriate_activities) * 0.8)]
    elif pace == "slow":
        # Reduce activities by ~40%
        appropriate_activities = appropriate_activities[:int(len(appropriate_activities) * 0.6)]
    
    return appropriate_activities

def get_recommended_content(
    db: Session, 
    recovery_phase: RecoveryPhase, 
    onboarding_tags: List[str]
) -> List[str]:
    """
    Retrieve appropriate content for the user based on their recovery phase and profile
    """
    # Query for content appropriate for this phase
    content_items = db.query(ContentItem).all()
    
    # Filter content based on recovery phase and tags
    recommended_content = []
    
    for content in content_items:
        content_phases = content.recovery_phases or []
        content_conditions = content.conditions or []
        
        # Check if content is appropriate for current phase
        if recovery_phase.value not in content_phases:
            continue
        
        # Check if content addresses any of the user's conditions/tags
        matching_tags = set(content_conditions).intersection(set(onboarding_tags))
        if matching_tags or not content_conditions:
            recommended_content.append(content.id)
    
    return recommended_content

def create_daily_activity_plan(
    activity_ids: List[str], 
    pace: str
) -> Dict[str, List[str]]:
    """
    Create a daily activity plan for the week based on available activities
    """
    days_of_week = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday']
    daily_plan = {day: [] for day in days_of_week}
    
    # Distribute activities across days
    activity_count = len(activity_ids)
    activities_per_day = {
        "standard": 4,  # Standard pace: ~4 activities per day
        "gradual": 3,   # Gradual pace: ~3 activities per day
        "slow": 2       # Slow pace: ~2 activities per day
    }
    
    target_activities = activities_per_day.get(pace, 4)
    
    # Ensure hydration is added for every day
    hydration_activity = "hydration_tracker"  # Placeholder, would be a real ID in production
    for day in days_of_week:
        daily_plan[day].append(hydration_activity)
    
    # Distribute remaining activities
    day_index = 0
    for activity_id in activity_ids:
        if activity_id == hydration_activity:
            continue  # Skip hydration as we already added it
            
        day = days_of_week[day_index]
        if len(daily_plan[day]) < target_activities:
            daily_plan[day].append(activity_id)
        
        # Move to next day
        day_index = (day_index + 1) % 7
    
    return daily_plan

def generate_initial_recovery_plan(
    db: Session, 
    user_id: str, 
    onboarding_profile: OnboardingProfile
) -> RecoveryPlan:
    """
    Generate initial recovery plan based on onboarding profile
    """
    # Calculate postpartum period
    postpartum_data = calculate_postpartum_period(onboarding_profile.baby_dob)
    days_postpartum = postpartum_data["days_postpartum"]
    weeks_postpartum = postpartum_data["weeks_postpartum"]
    
    # Determine recovery phase
    current_phase = determine_recovery_phase(days_postpartum)
    
    # Determine recovery pace
    pace = determine_recovery_pace(onboarding_profile)
    
    # Get appropriate activities
    onboarding_tags = onboarding_profile.onboarding_tags or []
    activity_ids = get_appropriate_activities(db, current_phase, onboarding_tags, pace)
    
    # Create daily activity plan
    daily_activities = create_daily_activity_plan(activity_ids, pace)
    
    # Get recommended content
    recommended_content = get_recommended_content(db, current_phase, onboarding_tags)
    
    # Generate custom recommendations based on profile
    custom_recommendations = []
    if "delivery_c_section" in onboarding_tags:
        custom_recommendations.append("Focus on incision care and gentle movement")
    if "high_pain" in onboarding_tags:
        custom_recommendations.append("Prioritize pain management and rest")
    if "poor_sleep" in onboarding_tags:
        custom_recommendations.append("Try to sleep when baby sleeps, even during the day")
    
    # Create recovery plan
    recovery_plan = RecoveryPlan(
        id=str(uuid.uuid4()),
        user_id=user_id,
        current_phase=current_phase,
        start_date=datetime.now().date(),
        last_updated=datetime.now(),
        weeks_postpartum=weeks_postpartum,
        days_postpartum=days_postpartum,
        daily_activities=daily_activities,
        recommended_content=recommended_content,
        custom_recommendations=custom_recommendations,
        alert_flags=[],
        pace=pace,
        next_milestone=f"Week {weeks_postpartum + 1}"
    )
    
    return recovery_plan

def update_recovery_plan(
    db: Session, 
    recovery_plan: RecoveryPlan, 
    onboarding_profile: OnboardingProfile
) -> RecoveryPlan:
    """
    Update recovery plan based on current postpartum period
    """
    # Update postpartum period
    postpartum_data = calculate_postpartum_period(onboarding_profile.baby_dob)
    days_postpartum = postpartum_data["days_postpartum"]
    weeks_postpartum = postpartum_data["weeks_postpartum"]
    
    # Check if phase has changed
    current_phase = determine_recovery_phase(days_postpartum)
    phase_changed = current_phase != recovery_plan.current_phase
    
    # Update basic fields
    recovery_plan.current_phase = current_phase
    recovery_plan.last_updated = datetime.now()
    recovery_plan.weeks_postpartum = weeks_postpartum
    recovery_plan.days_postpartum = days_postpartum
    
    # If phase has changed, update activities and content
    if phase_changed:
        onboarding_tags = onboarding_profile.onboarding_tags or []
        activity_ids = get_appropriate_activities(db, current_phase, onboarding_tags, recovery_plan.pace)
        recovery_plan.daily_activities = create_daily_activity_plan(activity_ids, recovery_plan.pace)
        recovery_plan.recommended_content = get_recommended_content(db, current_phase, onboarding_tags)
        recovery_plan.next_milestone = f"Week {weeks_postpartum + 1}"
    
    return recovery_plan

def process_daily_check_in(
    db: Session, 
    user_id: str, 
    check_in_data: Dict
) -> List[str]:
    """
    Process a daily check-in and generate recommendations or alerts
    """
    # Get user and recovery plan
    user = db.query(User).filter(User.id == user_id).first()
    if not user or not user.recovery_plan:
        return ["No recovery plan found"]
    
    recovery_plan = user.recovery_plan
    
    # Get recent check-ins
    recent_check_ins = db.query(DailyCheckIn).filter(
        DailyCheckIn.user_id == user_id,
        DailyCheckIn.date >= (datetime.now().date() - timedelta(days=7))
    ).all()
    
    # Initialize recommendations and alerts
    recommendations = []
    alerts = []
    
    # Check for mood issues
    if check_in_data.get("mood") in ["very_low", "low"]:
        consecutive_low_mood = 1
        for check_in in recent_check_ins:
            if check_in.mood in ["very_low", "low"]:
                consecutive_low_mood += 1
            else:
                break
        
        if consecutive_low_mood >= 3:
            alerts.append("consecutive_low_mood")
            recommendations.append("Consider reaching out to a mental health professional")
        else:
            recommendations.append("Try to take some time for self-care today")
    
    # Check for pain issues
    if check_in_data.get("pain") in ["severe", "extreme"]:
        alerts.append("high_pain")
        recommendations.append("Contact your healthcare provider about your pain levels")
    
    # Check for sleep issues
    if check_in_data.get("sleep_quality") in ["very_poor", "poor"] or check_in_data.get("sleep_hours", 0) < 4:
        recommendations.append("Prioritize rest when possible, sleep when baby sleeps")
    
    # Check hydration
    if check_in_data.get("hydration_glasses", 0) < 6:
        recommendations.append("Try to increase your water intake")
    
    # Update recovery plan with any alerts
    if alerts:
        current_alerts = recovery_plan.alert_flags or []
        recovery_plan.alert_flags = list(set(current_alerts + alerts))
        db.add(recovery_plan)
    
    return recommendations 