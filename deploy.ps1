# PowerShell script to help with deployment
# Run this script to check if everything is ready

Write-Host "=== Sticky Notes Deployment Checklist ===" -ForegroundColor Cyan
Write-Host ""

# Check if git is initialized
Write-Host "1. Checking Git repository..." -ForegroundColor Yellow
if (Test-Path .git) {
    Write-Host "   ✓ Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "   ✗ Git not initialized" -ForegroundColor Red
    exit 1
}

# Check if remote is set
Write-Host "2. Checking GitHub remote..." -ForegroundColor Yellow
$remote = git remote -v
if ($remote) {
    Write-Host "   ✓ GitHub remote configured" -ForegroundColor Green
    Write-Host "   Remote: $remote" -ForegroundColor Gray
} else {
    Write-Host "   ⚠ GitHub remote not set" -ForegroundColor Yellow
    Write-Host "   Run: git remote add origin https://github.com/YOUR_USERNAME/sticky-notes.git" -ForegroundColor Gray
}

# Check requirements.txt
Write-Host "3. Checking requirements.txt..." -ForegroundColor Yellow
if (Test-Path requirements.txt) {
    Write-Host "   ✓ requirements.txt exists" -ForegroundColor Green
} else {
    Write-Host "   ✗ requirements.txt missing" -ForegroundColor Red
    exit 1
}

# Check Procfile
Write-Host "4. Checking Procfile..." -ForegroundColor Yellow
if (Test-Path Procfile) {
    Write-Host "   ✓ Procfile exists" -ForegroundColor Green
} else {
    Write-Host "   ✗ Procfile missing" -ForegroundColor Red
}

# Check settings.py
Write-Host "5. Checking settings.py..." -ForegroundColor Yellow
if (Test-Path sticky_notes/settings.py) {
    Write-Host "   ✓ settings.py exists" -ForegroundColor Green
} else {
    Write-Host "   ✗ settings.py missing" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Create GitHub repository: https://github.com/new" -ForegroundColor White
Write-Host "2. Add remote: git remote add origin https://github.com/YOUR_USERNAME/sticky-notes.git" -ForegroundColor White
Write-Host "3. Push code: git push -u origin main" -ForegroundColor White
Write-Host "4. Go to Render: https://dashboard.render.com" -ForegroundColor White
Write-Host "5. Follow instructions in DEPLOY_NOW.md" -ForegroundColor White
Write-Host ""

