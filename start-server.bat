@echo off
echo.
echo ========================================
echo    Laravel Development Server
echo ========================================
echo.
echo Starting server...
echo.
echo Server Information:
echo - URL: http://127.0.0.1:8000
echo - Host: 127.0.0.1
echo - Port: 8000
echo - Environment: Development
echo.
echo Press Ctrl+C to stop the server
echo ========================================
echo.
php artisan serve --host=127.0.0.1 --port=8000 