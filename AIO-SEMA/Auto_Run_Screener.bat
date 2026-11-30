@echo off
title Binance Futures AIO-DC&L (24/7 Automated Loop)
color 0A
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

echo ==============================================================================
echo        BINANCE FUTURES AIO-DC&L 24/7 AUTOMATED SCANNER
echo       (Automatically scans every 15m candle and updates reports)
echo ==============================================================================
echo.
echo Press Ctrl+C anytime to stop the auto-loop.
echo Starting background loop now...
echo.

%PY_CMD% auto_scanner_loop.py
pause

