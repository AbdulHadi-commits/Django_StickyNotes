# Sticky Notes - Django Web Application

A complete Django web application for managing sticky notes with full CRUD (Create, Read, Update, Delete) functionality.

## Features

- ✅ Create, Read, Update, and Delete notes
- ✅ Beautiful Bootstrap 5 UI
- ✅ Responsive design
- ✅ Django MVT architecture
- ✅ PEP 8 compliant code
- ✅ Function-based views
- ✅ Django forms with validation

## Project Structure

```
sticky_notes/
├── sticky_notes/          # Project settings
│   ├── __init__.py
│   ├── settings.py
│   ├── urls.py
│   ├── wsgi.py
│   └── asgi.py
├── notes/                 # Notes app
│   ├── migrations/
│   │   ├── __init__.py
│   │   └── 0001_initial.py
│   ├── __init__.py
│   ├── admin.py
│   ├── apps.py
│   ├── forms.py
│   ├── models.py
│   ├── urls.py
│   └── views.py
├── templates/             # HTML templates
│   ├── base.html
│   └── notes/
│       ├── notes_list.html
│       ├── note_detail.html
│       ├── note_form.html
│       └── note_confirm_delete.html
├── static/                # Static files
│   └── css/
│       └── style.css
├── manage.py
├── requirements.txt
└── README.md
```

## Installation

1. **Create a virtual environment (recommended):**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Run migrations:**
   ```bash
   python manage.py migrate
   ```

4. **Create a superuser (optional, for admin access):**
   ```bash
   python manage.py createsuperuser
   ```

5. **Run the development server:**
   ```bash
   python manage.py runserver
   ```

6. **Access the application:**
   - Main app: http://127.0.0.1:8000/
   - Admin panel: http://127.0.0.1:8000/admin/

## URLs

- `/` - List all notes
- `/note/create/` - Create a new note
- `/note/<id>/` - View note details
- `/note/<id>/update/` - Update a note
- `/note/<id>/delete/` - Delete a note

## Model

The `Note` model has the following fields:
- `title` (CharField, max_length=200)
- `content` (TextField)
- `created_at` (DateTimeField, auto_now_add=True)
- `updated_at` (DateTimeField, auto_now=True)

## Technologies Used

- Django 4.2+
- Bootstrap 5
- SQLite (default database)
- Python 3.8+

## Code Standards

- Follows PEP 8 style guide
- Uses Django best practices
- Function-based views (FBV)
- Django MVT architecture
- Proper template inheritance
- Static file management

## License

This project is open source and available for educational purposes.

