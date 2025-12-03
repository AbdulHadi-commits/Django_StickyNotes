# Deploy Sticky Notes to Render.com - Step by Step Guide

## Prerequisites
- GitHub account
- Render.com account (free)

## Step 1: Push Your Code to GitHub

1. **Initialize Git (if not already done):**
   ```bash
   git init
   git add .
   git commit -m "Initial commit - Sticky Notes Django app"
   ```

2. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Name it: `sticky-notes` (or any name you prefer)
   - Don't initialize with README
   - Click "Create repository"

3. **Push your code:**
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/sticky-notes.git
   git branch -M main
   git push -u origin main
   ```

## Step 2: Create PostgreSQL Database on Render

1. **Go to Render Dashboard:**
   - Visit https://dashboard.render.com
   - Sign up/Login (you can use GitHub to sign in)

2. **Create PostgreSQL Database:**
   - Click "New +" button
   - Select "PostgreSQL"
   - Fill in:
     - **Name:** `sticky-notes-db`
     - **Database:** `sticky_notes`
     - **User:** `sticky_notes_user`
     - **Region:** Choose closest to you
     - **PostgreSQL Version:** 15 (or latest)
     - **Plan:** Free (for testing)
   - Click "Create Database"
   - **IMPORTANT:** Copy the "Internal Database URL" - you'll need this!

## Step 3: Create Web Service on Render

1. **Create New Web Service:**
   - Click "New +" button
   - Select "Web Service"
   - Connect your GitHub account (if not connected)
   - Select your repository: `sticky-notes`

2. **Configure the Service:**
   - **Name:** `sticky-notes` (or your preferred name)
   - **Region:** Same as your database
   - **Branch:** `main`
   - **Root Directory:** (leave empty)
   - **Runtime:** `Python 3`
   - **Build Command:** 
     ```
     pip install -r requirements.txt && python manage.py migrate && python manage.py collectstatic --noinput
     ```
   - **Start Command:**
     ```
     gunicorn sticky_notes.wsgi:application
     ```

3. **Add Environment Variables:**
   Click "Advanced" → "Add Environment Variable" and add:
   
   - **Key:** `SECRET_KEY`
     **Value:** Generate a random key (you can use: `python -c "import secrets; print(secrets.token_urlsafe(50))"`)
   
   - **Key:** `DEBUG`
     **Value:** `False`
   
   - **Key:** `ALLOWED_HOSTS`
     **Value:** `sticky-notes.onrender.com` (or your service name)
   
   - **Key:** `DATABASE_URL`
     **Value:** Paste the Internal Database URL from Step 2

4. **Create the Service:**
   - Click "Create Web Service"
   - Wait for deployment (5-10 minutes)

## Step 4: Create Superuser

After deployment completes:

1. **Open Render Shell:**
   - Go to your service dashboard
   - Click "Shell" tab
   - Run:
     ```bash
     python manage.py createsuperuser
     ```
   - Enter username, email, and password

## Step 5: Access Your App

- Your app will be live at: `https://sticky-notes.onrender.com`
- Admin panel: `https://sticky-notes.onrender.com/admin/`

## Troubleshooting

### If deployment fails:

1. **Check Build Logs:**
   - Go to your service → "Logs" tab
   - Look for error messages

2. **Common Issues:**
   - **Missing dependencies:** Make sure `requirements.txt` has all packages
   - **Database connection:** Verify `DATABASE_URL` is correct
   - **Static files:** Ensure `collectstatic` runs in build command
   - **Secret key:** Make sure `SECRET_KEY` is set

3. **Check Environment Variables:**
   - Go to "Environment" tab
   - Verify all variables are set correctly

### If app shows errors:

1. **Check Runtime Logs:**
   - Go to "Logs" tab
   - Look for Python errors

2. **Verify Database:**
   - Make sure migrations ran successfully
   - Check database connection

## Quick Commands Reference

```bash
# Generate Secret Key
python -c "import secrets; print(secrets.token_urlsafe(50))"

# Test locally with production settings
export DATABASE_URL="your-database-url"
export SECRET_KEY="your-secret-key"
export DEBUG=False
export ALLOWED_HOSTS=localhost,127.0.0.1
python manage.py runserver
```

## Render Free Tier Limits

- **Web Services:** Sleep after 15 minutes of inactivity
- **PostgreSQL:** 90 days free trial, then $7/month
- **Build Time:** Unlimited
- **Bandwidth:** 100 GB/month

## Need Help?

- Render Docs: https://render.com/docs
- Render Community: https://community.render.com
- Check your service logs for detailed error messages

---

**Your app will be live in about 10 minutes!** 🚀

