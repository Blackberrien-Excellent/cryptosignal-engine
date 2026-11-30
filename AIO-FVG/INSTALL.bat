@echo off
title FVG Screener — Setup ^& Run
color 0A

echo.
echo  =====================================================
echo   FVG SCREENER  —  Dependency Installer ^& Runner
echo  =====================================================
echo.

REM ── Check Python ──────────────────────────────────────
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found in PATH.
    echo  Please install Python 3.11 from https://python.org
    echo  Make sure to tick "Add Python to PATH" during install.
    echo.
    pause
    exit /b 1
)
echo  Python found:
python --version
echo.

REM ── Upgrade pip ───────────────────────────────────────
echo  [1/4] Upgrading pip...
python -m pip install --upgrade pip --quiet
echo        Done.
echo.

REM ── Install / update core libs ────────────────────────
echo  [2/4] Installing / updating  ccxt  (exchange data)...
python -m pip install --upgrade ccxt
echo.

echo  [3/4] Installing / updating  rich  (terminal UI)...
python -m pip install --upgrade rich
echo.

echo  [4/4] Installing / updating  numpy  ^&  pandas ...
python -m pip install --upgrade numpy pandas
echo.

echo  =====================================================
echo   All dependencies installed / updated successfully!
echo  =====================================================
echo.

REM ── Ask to run now ────────────────────────────────────
set /p RUNOW= Run FVG Screener now? [Y/N]:
if /i "%RUNOW%"=="Y" (
    echo.
    echo  Starting screener...
    echo.
    python "%~dp0fvg_screener.py"
)

echo.
pause