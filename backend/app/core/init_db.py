from app.core.database import engine
from app.models.database import Base

def init_db():
    """Initialize the database by creating all tables"""
    Base.metadata.create_all(bind=engine)

if __name__ == "__main__":
    print("Creating database tables...")
    init_db()
    print("Database tables created successfully!") 