Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    Laravel Development Server" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Starting server..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Server Information:" -ForegroundColor Green
Write-Host "  • URL: http://127.0.0.1:8000" -ForegroundColor White
Write-Host "  • Host: 127.0.0.1" -ForegroundColor White
Write-Host "  • Port: 8000" -ForegroundColor White
Write-Host "  • Environment: Development" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Red
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
php artisan serve --host=127.0.0.1 --port=8000 