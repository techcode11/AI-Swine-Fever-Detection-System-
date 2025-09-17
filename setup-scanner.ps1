# AI Pig Health Scanner Setup Script for PowerShell

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "AI Pig Health Scanner Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
Write-Host "Checking Python installation..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Python found: $pythonVersion" -ForegroundColor Green
    } else {
        throw "Python not found"
    }
} catch {
    Write-Host "Python is not installed or not in PATH." -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Python 3.8 or higher from:" -ForegroundColor Yellow
    Write-Host "https://www.python.org/downloads/" -ForegroundColor Blue
    Write-Host ""
    Write-Host "Make sure to check 'Add Python to PATH' during installation." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Create virtual environment
Write-Host "Creating virtual environment..." -ForegroundColor Yellow
python -m venv .venv

if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed to create virtual environment." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& .\.venv\Scripts\Activate.ps1

# Upgrade pip
Write-Host "Upgrading pip..." -ForegroundColor Yellow
python -m pip install --upgrade pip

# Install requirements
Write-Host "Installing required packages..." -ForegroundColor Yellow
pip install -r requirements-onnx.txt

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "Setup Complete!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "The AI scanner is now ready to use." -ForegroundColor Green
    Write-Host ""
    Write-Host "To activate the environment in the future, run:" -ForegroundColor Yellow
    Write-Host ".\.venv\Scripts\Activate.ps1" -ForegroundColor Blue
    Write-Host ""
    Write-Host "To test the scanner, run:" -ForegroundColor Yellow
    Write-Host "python script\onnx_detect.py --help" -ForegroundColor Blue
    Write-Host ""
} else {
    Write-Host "Setup failed. Please check the error messages above." -ForegroundColor Red
}

Read-Host "Press Enter to exit"

