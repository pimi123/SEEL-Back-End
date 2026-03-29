# setup-backend.ps1
# This script sets up the Laravel backend environment locally

# Exit on error
$ErrorActionPreference = "Stop"

Write-Host "✅ Starting Laravel backend setup..." -ForegroundColor Green

# 1️⃣ Check if PHP is installed
if (-not (Get-Command php -ErrorAction SilentlyContinue)) {
    Write-Host "❌ PHP is not installed or not in PATH. Please install PHP first." -ForegroundColor Red
    exit 1
}

# 2️⃣ Check if Composer is installed
if (-not (Get-Command composer -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Composer is not installed or not in PATH. Please install Composer first." -ForegroundColor Red
    exit 1
}

# 3️⃣ Install PHP dependencies
Write-Host "📦 Installing PHP dependencies with Composer..."
composer install

# 4️⃣ Copy .env example if .env does not exist
if (-not (Test-Path ".env")) {
    Write-Host "⚙️ Creating .env file from .env.example..."
    Copy-Item ".env.example" ".env"
}

# 5️⃣ Generate application key
Write-Host "🔑 Generating application key..."
php artisan key:generate

# 6️⃣ Run migrations
Write-Host "🗄 Running database migrations..."
php artisan migrate

# 7️⃣ Optional: Seed database (uncomment if you have seeders)
# Write-Host "🌱 Seeding database..."
# php artisan db:seed

# 8️⃣ Clear and cache routes (optional)
php artisan route:clear
php artisan route:cache

# 9️⃣ Start Laravel server (on port 8000 by default)
Write-Host "🚀 Starting Laravel development server on http://127.0.0.1:8000"
php artisan serve

Write-Host "🎉 Laravel backend setup complete!" -ForegroundColor Green