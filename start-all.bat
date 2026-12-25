@echo off
echo ========================================
echo Start Tax Project - Frontend + Backend
echo ========================================

echo.
echo [1/2] Start Backend (порт 8000)...
start "Tax Backend" cmd /k "cd /d "%~dp0backend" && ..\.venv\Scripts\python -m uvicorn app.api.server:app --host 127.0.0.1 --port 8000 --reload"

timeout /t 3 /nobreak >nul

echo.
echo [2/2] Start Frontend...
start "Tax Frontend" cmd /k "cd /d "%~dp0frontend" && npm run dev"

echo.
echo ========================================
echo Congrats! Open windows:
echo   - Backend: http://127.0.0.1:8000/docs
echo   - Frontend: http://localhost:5173
echo ========================================
echo.
echo Close the window when you finish your work
pause
