@echo off
title Crypto Screener - All Binance Futures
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
echo    Scanning ALL Binance Futures Section (~760 Pairs)...
echo    Criteria: 1H RSI ^> 50 ^| 30M RSI ^> 55 ^| Price ^> 30M EMA 100
echo ========================================================
%PY_CMD% crypto_screener.py --all
echo.
echo Opening latest report in browser...
start screener_latest_report.html
echo.
pause
