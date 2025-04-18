import requests
from datetime import datetime, time

# Sample onboarding data
data = {
    "name": "Jane Doe",
    "age": 30,
    "timezone": "America/New_York",
    "email": "jane@example.com",
    
    "has_partner": True,
    "baby_dob": datetime.now().isoformat(),
    "multiple_birth": False,
    "number_of_babies": 1,
    
    "delivery_type": "vaginal",
    "complications": ["mild_tearing"],
    "pain_level": 6,
    "sleep_quality": 4,
    
    "pre_existing_conditions": ["anxiety"],
    
    "employment_status": "on_leave",
    "living_setup": "with_partner",
    
    "emotional_goals": ["reduce_anxiety", "better_sleep"],
    "recovery_goals": ["physical_healing", "establish_routine"],
    
    "notification_tone": "gentle",
    "preferred_content_format": "mixed",
    "dnd_start_time": "22:00:00",
    "dnd_end_time": "06:00:00",
    
    "enable_wearable_sync": False,
    "enable_cloud_sync": True
}

# Make the request
response = requests.post(
    "http://localhost:8000/api/v1/onboarding/submit",
    json=data
)

# Print the response
print("\nResponse Status:", response.status_code)
print("\nResponse Body:")
print(response.json()) 