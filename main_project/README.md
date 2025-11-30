# Portfolio Project

A simple Django-based portfolio website to showcase your projects.

## Features

- 📱 Responsive design
- 🎨 Modern UI with gradient styling
- 💳 Project cards with descriptions and links
- 🗄️ Database-backed projects using Django ORM

## Project Structure

```
main_project/
├── main_app/              # Main application
│   ├── models.py          # Project model
│   ├── views.py           # Views for portfolio
│   ├── urls.py            # URL routing
│   ├── templates/
│   │   └── portfolio.html  # Portfolio template
│   └── migrations/        # Database migrations
├── main_project/          # Project settings
│   ├── settings.py        # Django settings
│   ├── urls.py            # URL configuration
│   └── wsgi.py            # WSGI config
├── manage.py              # Django management
└── db.sqlite3             # SQLite database
```

## Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/portfolio.git
cd portfolio
```

2. Create a virtual environment:
```bash
python -m venv venv
source venv/Scripts/activate  # On Windows
```

3. Install dependencies:
```bash
pip install django
```

4. Apply migrations:
```bash
python manage.py migrate
```

5. Create a superuser:
```bash
python manage.py createsuperuser
```

6. Run the development server:
```bash
python manage.py runserver
```

7. Visit `http://localhost:8000` to see your portfolio!

## Adding Projects

1. Go to `http://localhost:8000/admin`
2. Log in with your superuser credentials
3. Click on "Projects" and add new projects with:
   - Title
   - Description
   - Link (optional)

## Models

### Project
- `title` - Project title (CharField, max 200 chars)
- `description` - Project description (TextField)
- `link` - Project URL (URLField, optional)
- `created_at` - Creation timestamp (auto-populated)

## Technology Stack

- **Backend**: Django 5.2+
- **Database**: SQLite
- **Frontend**: HTML5 + CSS3
- **Python**: 3.8+

## License

MIT License - feel free to use this project for your own portfolio!
