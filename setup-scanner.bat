@echo off
echo ========================================
echo AI Pig Health Scanner Setup
echo ========================================
echo.

echo Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Python is not installed or not in PATH.
    echo.
    echo Please install Python 3.8 or higher from:
    echo https://www.python.org/downloads/
    echo.
    echo Make sure to check "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)

echo Python found! Creating virtual environment...
python -m venv .venv

echo Activating virtual environment...
call .venv\Scripts\activate.bat

echo Installing required packages...
pip install --upgrade pip
pip install -r requirements-onnx.txt

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo The AI scanner is now ready to use.
echo.
echo To activate the environment in the future, run:
echo .venv\Scripts\activate.bat
echo.
echo To test the scanner, run:
echo python script\onnx_detect.py --help
echo.
pause

