from pydantic_settings import BaseSettings
from typing import Optional

class Settings(BaseSettings):
    PROJECT_NAME: str = "Cradlely"
    API_V1_STR: str = "/api/v1"
    
    # Server
    PORT: int = 8000
    HOST: str = "127.0.0.1"
    
    # Database - Using SQLite for testing
    SQLALCHEMY_DATABASE_URI: str = "sqlite:///./cradlely.db"
    
    # JWT
    SECRET_KEY: str = "your-secret-key-here"  # Change in production
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 30
    
    # Redis
    REDIS_HOST: str = "localhost"
    REDIS_PORT: int = 6379
    
    class Config:
        case_sensitive = True
        env_file = ".env"

settings = Settings() 