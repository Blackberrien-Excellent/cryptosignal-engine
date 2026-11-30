@echo off
title AIO-ORB Screener (5AM - 9AM PKT) - Binance Futures
cd /d "%~dp0"
echo =============================================================
echo        AIO-ORB (All-In-One Opening Range Breakout)
echo     Binance USDT-M Futures Screener (5AM - 9AM PKT)
echo =============================================================
echo.
python aio_orb_screener.py
echo.
pause

