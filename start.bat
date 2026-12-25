@echo off
title EmerFue - Fuel Delivery System
echo ========================================================
echo        Starting EmerFue (Frontend + Backend)
echo ========================================================
echo.
echo [1/2] Opening application in your default browser...
start http://localhost:5173
echo [2/2] Launching backend server and frontend client...
call npm run dev
pause
