from typing import List, Dict
from app.models.onboarding import OnboardingRequest, DeliveryType, PreExistingCondition

def generate_onboarding_tags(data: OnboardingRequest) -> List[str]:
    """
    Generate tags based on user's onboarding information.
    These tags will be used for content personalization and support group matching.
    """
    tags = []
    
    # Delivery-related tags
    tags.append(f"delivery_{data.delivery_type.value}")
    if data.complications:
        tags.extend([f"complication_{comp.lower()}" for comp in data.complications])
    
    # Pain and sleep tags
    if data.pain_level >= 7:
        tags.append("high_pain")
    elif data.pain_level >= 4:
        tags.append("moderate_pain")
        
    if data.sleep_quality <= 3:
        tags.append("poor_sleep")
    elif data.sleep_quality <= 6:
        tags.append("moderate_sleep")
    
    # Health condition tags
    for condition in data.pre_existing_conditions:
        tags.append(f"condition_{condition.value}")
    
    # Family situation tags
    if data.has_partner:
        tags.append("has_partner")
    if data.multiple_birth:
        tags.append("multiple_birth")
        tags.append(f"babies_{data.number_of_babies}")
    
    # Lifestyle tags
    tags.append(f"employment_{data.employment_status.value}")
    tags.append(f"living_{data.living_setup.value}")
    
    return list(set(tags))  # Remove any duplicates

def generate_recovery_profile(data: OnboardingRequest) -> Dict:
    """
    Generate initial recovery profile based on onboarding data.
    This profile will be used to customize the recovery journey.
    """
    profile = {
        "risk_factors": [],
        "support_needs": [],
        "recommended_activities": [],
        "recovery_pace": "standard",
        "content_preferences": {}
    }
    
    # Assess risk factors
    if data.delivery_type == DeliveryType.C_SECTION:
        profile["risk_factors"].append("surgical_recovery")
        profile["recovery_pace"] = "gradual"
    
    if data.complications:
        profile["risk_factors"].extend(data.complications)
        profile["recovery_pace"] = "gradual"
    
    if PreExistingCondition.DEPRESSION in data.pre_existing_conditions:
        profile["risk_factors"].append("mental_health_monitoring")
        profile["support_needs"].append("mental_health_support")
    
    # Determine support needs
    if not data.has_partner:
        profile["support_needs"].append("single_parent_support")
    
    if data.multiple_birth:
        profile["support_needs"].append("multiple_birth_support")
        profile["recovery_pace"] = "gradual"
    
    # Recommend activities
    if data.pain_level >= 7:
        profile["recommended_activities"].extend([
            "gentle_stretching",
            "breathing_exercises",
            "pain_management_techniques"
        ])
    
    if data.sleep_quality <= 3:
        profile["recommended_activities"].extend([
            "sleep_hygiene",
            "power_napping",
            "relaxation_techniques"
        ])
    
    # Set content preferences
    profile["content_preferences"] = {
        "format": data.preferred_content_format.value,
        "notification_tone": data.notification_tone,
        "dnd_hours": {
            "start": data.dnd_start_time.isoformat(),
            "end": data.dnd_end_time.isoformat()
        }
    }
    
    return profile 