# Cradlely - Postpartum Wellness App

Cradlely is a comprehensive postpartum wellness and recovery app designed to support new mothers through their postpartum journey. The app provides personalized recovery plans, daily wellness tracking, and expert guidance.

## Features

- 🎯 Personalized recovery plans based on delivery type and individual needs
- 📊 Daily wellness tracking and progress monitoring
- 💪 Guided exercises and recovery activities
- 🧘‍♀️ Mental health and emotional support
- 📝 Symptom tracking and health insights
- 🔔 Customizable reminders and notifications

## Tech Stack

### Frontend
- Flutter 3.x
- Riverpod for state management
- go_router for navigation
- Hive for local storage
- Material 3 design system

### Backend
- Python/FastAPI
- SQLAlchemy for ORM
- PostgreSQL database
- JWT authentication

## Getting Started

### Prerequisites
- Flutter 3.x
- Python 3.12+
- PostgreSQL

### Frontend Setup
1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

### Backend Setup
1. Create a virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

2. Install dependencies:
```bash
pip install -r backend/requirements.txt
```

3. Run the server:
```bash
uvicorn app.main:app --reload --app-dir backend
```

## Project Structure

```
cradlely/
├── frontend/
│   ├── lib/
│   │   ├── app/
│   │   ├── core/
│   │   └── features/
│   │       ├── onboarding/
│   │       ├── recovery/
│   │       └── wellness/
│   └── assets/
└── backend/
    ├── app/
    │   ├── models/
    │   ├── routes/
    │   └── services/
    └── tests/
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details. 