@echo off
title Binance Futures AIO-DC&L (Dual Channels & Line) Screener
color 0B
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

:MENU
cls
echo ==============================================================================
echo        BINANCE FUTURES AIO-DC&L (DUAL CHANNELS & LINE) SCREENER
echo             (100%% Exact Pine Script v6 Indicator Replication)
echo ==============================================================================
echo.
echo   CHOOSE TIMEFRAME TO SCAN:
echo   -------------------------------------------------------------------------
echo     [1] 15m Timeframe  (15 Minutes Scalping - Standard Indicator Default)
echo     [2] 30m Timeframe  (30 Minutes Intraday)
echo     [3] 1h  Timeframe  (1 Hour Swing - Recommended)
echo     [4] 4h  Timeframe  (4 Hours Trend)
echo     [5] 1d  Timeframe  (Daily Macro)
echo     [6] 1w  Timeframe  (Weekly Position)
echo.
echo   ADVANCED / QUICK PRESETS:
echo   -------------------------------------------------------------------------
echo     [7] 1h FRESH SIGNALS ONLY  (Sirf New BUY & SELL Alerts)
echo     [8] 15m FRESH SIGNALS ONLY (Sirf New Scalp Alerts)
echo     [9] Custom Settings (MA Mid Line Toggle + MA Type + VWAP Mode)
echo.
echo     [0] Exit
echo ==============================================================================
set /p tf_choice="Option Select Karein [1-9, 0] (Default 1): "

if "%tf_choice%"=="" set tf_choice=1
if "%tf_choice%"=="0" exit /b
if "%tf_choice%"=="1" goto SCAN_15M
if "%tf_choice%"=="2" goto SCAN_30M
if "%tf_choice%"=="3" goto SCAN_1H
if "%tf_choice%"=="4" goto SCAN_4H
if "%tf_choice%"=="5" goto SCAN_1D
if "%tf_choice%"=="6" goto SCAN_1W
if "%tf_choice%"=="7" goto SCAN_1H_FRESH
if "%tf_choice%"=="8" goto SCAN_15M_FRESH
if "%tf_choice%"=="9" goto SCAN_CUSTOM

echo Invalid Choice! Wapas koshish karein.
timeout /t 2 >nul
goto MENU

:SCAN_15M
echo.
echo Starting 15m Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 15m --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_30M
echo.
echo Starting 30m Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 30m --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_1H
echo.
echo Starting 1h Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 1h --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_4H
echo.
echo Starting 4h Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 4h --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_1D
echo.
echo Starting 1d Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 1d --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_1W
echo.
echo Starting 1w Binance Futures Scan (AIO-DC&L)...
%PY_CMD% smaema_screener.py --tf 1w --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter all
goto FINISH

:SCAN_1H_FRESH
echo.
echo Scanning 1h Fresh Triggers (Buy/Sell Alerts only)...
%PY_CMD% smaema_screener.py --tf 1h --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter fresh
goto FINISH

:SCAN_15M_FRESH
echo.
echo Scanning 15m Fresh Triggers (Scalp Buy/Sell Alerts only)...
%PY_CMD% smaema_screener.py --tf 15m --ma-type EMA --ma-len 240 --show-ma-mid-line --vwap-mode VWAP --vwap-len 48 --filter fresh
goto FINISH

:SCAN_CUSTOM
cls
echo ==============================================================================
echo                      CUSTOM AIO-DC&L SETTINGS
echo ==============================================================================
echo.
echo   [1] Select Timeframe:
echo       1 = 15m (Default)
echo       2 = 30m
echo       3 = 1h
echo       4 = 4h
echo       5 = 1d
echo       6 = 1w
echo   -------------------------------------------------------------------------
set "c_tf_opt="
set /p c_tf_opt="Timeframe Option [1-6] (Default 1): "
set "C_TF=15m"
if "%c_tf_opt%"=="1" set "C_TF=15m"
if "%c_tf_opt%"=="2" set "C_TF=30m"
if "%c_tf_opt%"=="3" set "C_TF=1h"
if "%c_tf_opt%"=="4" set "C_TF=4h"
if "%c_tf_opt%"=="5" set "C_TF=1d"
if "%c_tf_opt%"=="6" set "C_TF=1w"

echo.
echo   [2] MA Mid Line Mode:
echo       1 = OFF (Channel High/Low breaks - Default)
echo       2 = ON  (MA Mid Line breaks - hides channel)
echo   -------------------------------------------------------------------------
set "c_mid_opt="
set /p c_mid_opt="Mid Line Option [1-2] (Default 1): "
set "C_MID_FLAG="
if "%c_mid_opt%"=="2" set "C_MID_FLAG=--show-ma-mid-line"

echo.
echo   [3] Select Moving Average Type:
echo       1 = EMA (Exponential MA - Default)
echo       2 = SMA (Simple MA)
echo   -------------------------------------------------------------------------
set "c_ma_opt="
set /p c_ma_opt="MA Type Option [1-2] (Default 1): "
set "C_MATYPE=EMA"
if "%c_ma_opt%"=="1" set "C_MATYPE=EMA"
if "%c_ma_opt%"=="2" set "C_MATYPE=SMA"

set "C_MALEN=240"

echo.
echo   [4] Enter MA Length / Period (min 1, max 5000):
echo       Default Length = 240 (Pine Script Standard)
echo   -------------------------------------------------------------------------
set "c_len_input="
set /p c_len_input="MA Length (Default 240): "
if not "%c_len_input%"=="" set "C_MALEN=%c_len_input%"

:RUN_VWAP_CHOICE
echo.
echo   [5] Select VWAP Mode:
echo       1 = VWAP (VWAP Line on hl2 - Default)
echo       2 = CVWAP (Channel VWAP on High/Low)
echo       3 = None
echo   -------------------------------------------------------------------------
set "c_vwap_opt="
set /p c_vwap_opt="VWAP Option [1-3] (Default 1): "
set "C_VWAPMODE=VWAP"
if "%c_vwap_opt%"=="1" set "C_VWAPMODE=VWAP"
if "%c_vwap_opt%"=="2" set "C_VWAPMODE=CVWAP"
if "%c_vwap_opt%"=="3" set "C_VWAPMODE=None"

echo.
echo ==============================================================================
echo   Running Custom Scan: TF=%C_TF% ^| MA=%C_MATYPE% (%C_MALEN%) ^| VWAP=%C_VWAPMODE%
echo ==============================================================================
"%PY_CMD%" smaema_screener.py --tf %C_TF% --ma-type %C_MATYPE% --ma-len %C_MALEN% --vwap-mode %C_VWAPMODE% %C_MID_FLAG%
goto FINISH

:FINISH
echo.
if exist "smaema_latest_report.html" (
    echo [+] Opening Live HTML Report in browser...
    start smaema_latest_report.html
)
echo.
echo ==============================================================================
echo Scan Complete!
echo Press any key to return to main menu or close this window.
echo ==============================================================================
pause >nul
goto MENU
