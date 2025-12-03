# 🚀 START HERE - Deploy to Render in 15 Minutes!

## ✅ Your Code is Ready!

Everything is prepared and committed to git. Follow these steps:

## 📋 Quick Steps:

### 1. Push to GitHub (2 min)
```bash
# Create a new repo at: https://github.com/new
# Name it: sticky-notes
# Then run:
git remote add origin https://github.com/YOUR_USERNAME/sticky-notes.git
git branch -M main
git push -u origin main
```

### 2. Create Database on Render (2 min)
- Go to: https://dashboard.render.com
- Click "New +" → "PostgreSQL"
- Name: `sticky-notes-db`
- **Copy the Internal Database URL!**

### 3. Create Web Service (3 min)
- Click "New +" → "Web Service"
- Connect GitHub repo
- **Build Command:**
  ```
  pip install -r requirements.txt && python manage.py migrate && python manage.py collectstatic --noinput
  ```
- **Start Command:**
  ```
  gunicorn sticky_notes.wsgi:application
  ```

### 4. Add Environment Variables (2 min)

Add these 4 variables:

1. **SECRET_KEY** = `Ei6TUbGDcCyW7wvjumQD4X7Kcv9o_fzN-xZF1lg7ICuMuzJzozv4Hnb-u9VnV9tRtzk`
2. **DEBUG** = `False`
3. **ALLOWED_HOSTS** = `sticky-notes.onrender.com`
4. **DATABASE_URL** = (paste from Step 2)

### 5. Deploy & Create Admin (5 min)
- Click "Create Web Service"
- Wait for deployment
- Open "Shell" tab
- Run: `python manage.py createsuperuser`

## 🎉 Done!

Your app: `https://sticky-notes.onrender.com`

---

**See `DEPLOY_NOW.md` for detailed step-by-step instructions!**

