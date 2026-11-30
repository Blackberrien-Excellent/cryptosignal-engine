@echo off
title Crypto Screener - Extreme Low 1H RSI (Oversold)
cd /d "%~dp0"

where python >nul 2>&1
if %ERRORLEVEL% equ 0 (
    set "PY_CMD=python"
) else if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
) else if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
) else if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
) else (
    set "PY_CMD=python"
)

echo ========================================================
echo    Scanning Extreme Low 1H RSI (^<= 25.0 Oversold)...
echo    Criteria: 1H RSI ^<= 25.0 (Reversal ^& Bounce Setups)
echo ========================================================
%PY_CMD% crypto_screener.py --extreme-low
echo.
echo Opening latest report in browser...
start screener_latest_report.html
echo.
pause
