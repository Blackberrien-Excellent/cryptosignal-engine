@echo off
title AIO-XRO Screener - 1-Click Complete Auto Setup
color 0b
cd /d "%~dp0"

echo ================================================================================
echo            AIO-XRO CRYPTO SCREENER - 1-CLICK AUTOMATIC SETUP
echo ================================================================================
echo  Yeh installer check karega ke aapke computer me Python aur tamam zaroori
echo  libraries mojood hain ya nahi. Agar kuch missing hua toh khud install karega!
echo ================================================================================
echo.

:: 1. Check if Python is already accessible
set "PY_CMD="

where python >nul 2>&1
if %ERRORLEVEL% equ 0 (
    set "PY_CMD=python"
    goto :PYTHON_FOUND
)

if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
    goto :PYTHON_FOUND
)
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
    goto :PYTHON_FOUND
)
if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
    goto :PYTHON_FOUND
)
if exist "C:\Program Files\Python311\python.exe" (
    set "PY_CMD=C:\Program Files\Python311\python.exe"
    goto :PYTHON_FOUND
)
if exist "C:\Program Files\Python312\python.exe" (
    set "PY_CMD=C:\Program Files\Python312\python.exe"
    goto :PYTHON_FOUND
)

:: 2. If Python is NOT found, auto download and install Python
echo [!] Python detect nahi hua.
echo [*] Internet se official Python 3.11 installer download ho raha hai...
echo     (Please wait, isme 1-2 minute lag sakte hain)...
echo.

set "PY_INSTALLER=%TEMP%\python_installer_aio.exe"
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; (New-Object System.Net.WebClient).DownloadFile('https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe', '%PY_INSTALLER%')"

if not exist "%PY_INSTALLER%" (
    echo [X] Download me masla aya. Alternate download method use ho raha hai...
    curl -L -o "%PY_INSTALLER%" https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe
)

if not exist "%PY_INSTALLER%" (
    echo.
    echo [ERROR] Python download nahi ho saka! Internet connection check karein.
    echo Aap khud https://www.python.org se Python download karke install kar sakte hain.
    goto :FAIL
)

echo [*] Python silently install ho raha hai (PATH auto-enable ke sath)...
start /wait "" "%PY_INSTALLER%" /quiet InstallAllUsers=0 PrependPath=1 Include_test=0 Include_pip=1
del /f /q "%PY_INSTALLER%" >nul 2>&1

:: Re-check newly installed python path
if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
) else (
    set "PY_CMD=python"
)

:PYTHON_FOUND
echo [+] Python detected:
%PY_CMD% --version
echo.

:: 3. Install / Upgrade pip and required libraries
echo ================================================================================
echo [*] Tamam zaroori Python libraries (ccxt, pandas, ta, aiohttp) install ho rahi hain...
echo ================================================================================
%PY_CMD% -m pip install --upgrade pip
%PY_CMD% -m pip install ccxt pandas ta aiohttp

:: 4. Verify everything works
echo.
echo [*] Installation verify ki ja rahi hai...
%PY_CMD% -c "import ccxt, pandas, ta, aiohttp; print('[+] All libraries verified successfully!')"
if %ERRORLEVEL% neq 0 (
    echo.
    echo [!] Verification fail hui. Dobara try karein ya internet check karein.
    goto :FAIL
)

echo.
echo ================================================================================
echo                MUBARAK HO! SETUP KAMYABI SE MUKAMMAL HO GAYA
echo ================================================================================
echo  Aapka computer ab AIO-XRO Screener chalane ke liye 100%% ready hai.
echo.
echo  Aap ab direct Desktop folder me kisi bhi file par double click kar sakte hain:
echo    - Run_Scan_Top100.bat          (Top 100 volume coins)
echo    - Run_Scan_All_Futures.bat     (Poora Binance Futures section)
echo    - Run_Scan_Extreme_Low_RSI.bat (1H RSI ^<= 25 Oversold Reversals)
echo    - Run_Scan_Extreme_High_RSI.bat(1H RSI ^>= 85 Overbought Parabolics)
echo ================================================================================
echo.
pause
exit /b 0

:FAIL
echo.
echo ================================================================================
echo [X] Setup me masla aya. Guide parhein: A2Z_SETUP_AND_USER_GUIDE.txt
echo ================================================================================
pause
exit /b 1
