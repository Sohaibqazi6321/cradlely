from fastapi import APIRouter
from app.api.v1.endpoints import onboarding, recovery
from app.api.v1.endpoints import auth

api_router = APIRouter()

# Import and include other routers here
# Example:
# from app.api.v1.endpoints import users, auth
# api_router.include_router(users.router, prefix="/users", tags=["users"])
# api_router.include_router(auth.router, prefix="/auth", tags=["auth"])

# Include auth endpoints
api_router.include_router(
    auth.router,
    prefix="/auth",
    tags=["auth"]
)

# Include onboarding endpoints
api_router.include_router(
    onboarding.router,
    prefix="/onboarding",
    tags=["onboarding"]
)

# Include recovery endpoints
api_router.include_router(
    recovery.router,
    prefix="/recovery",
    tags=["recovery"]
) 