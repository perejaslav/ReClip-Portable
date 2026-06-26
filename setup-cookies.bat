@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo ReClip Cookie Setup Helper
echo ========================================
echo.
echo This script will help you set up cookies for ReClip.
echo.
echo The ONLY thing you need to do manually:
echo   1. Install the extension (this script will open the page)
echo   2. Click "Export" on YouTube
echo   3. Save the file
echo.

echo [Step 1/3] Opening Chrome Web Store for "Get cookies.txt LOCALLY"...
echo         (If you use Firefox, install "Export Cookies" addon manually)
echo.

rem Try to open Chrome Web Store URL
start https://chrome.google.com/webstore/detail/get-cookiestxt-locally/cclelndahbckbenkjhflpdbgdldlbecc

echo Press Enter AFTER you have:
echo   - Installed the extension
echo   - Opened YouTube in your browser
echo   - Logged into your YouTube account
echo.
pause

echo.
echo [Step 2/3] How to export cookies:
echo   1. Make sure you're on youtube.com (logged in)
echo   2. Click the puzzle piece icon (Extensions) in Chrome
echo   3. Click "Get cookies.txt LOCALLY"
echo   4. Click the "Export" button (↓ arrow)
echo   5. Save the file - remember where you saved it!
echo.
echo The file will be named something like:
echo   "cookies-youtube.com.txt" or just "cookies.txt"
echo.

echo Press Enter AFTER you have exported and saved the cookies file.
pause

echo.
echo [Step 3/3] Importing the cookies file...
echo.
echo Please enter the FULL PATH to your exported cookies file.
echo.
echo Example paths:
echo   C:\Users\YourName\Downloads\cookies-youtube.com.txt
echo   C:\Users\YourName\Desktop\cookies.txt
echo.

:GET_PATH
set /p COOKIE_PATH="Full path to cookies file: "

if "%COOKIE_PATH%"=="" (
    echo.
    echo [ERROR] Path cannot be empty. Please try again.
    goto GET_PATH
)

if not exist "%COOKIE_PATH%" (
    echo.
    echo [ERROR] File not found: "%COOKIE_PATH%"
    echo.
    echo Make sure you typed the correct path.
    echo Tip: You can drag-and-drop the file into this window.
    echo.
    goto GET_PATH
)

echo.
echo [OK] Found: "%COOKIE_PATH%"
echo.
echo Copying to ReClip folder as cookies.txt...

copy "%COOKIE_PATH%" "%~dp0cookies.txt"

if errorlevel 1 (
    echo.
    echo [ERROR] Failed to copy the file.
    echo Please manually copy your cookies file to:
    echo   %~dp0cookies.txt
    pause
    exit /b 1
)

echo.
echo ========================================
echo SUCCESS! Cookies set up!
echo ========================================
echo.
echo Cookies file location: %~dp0cookies.txt
echo.
echo Now you can:
echo   - Run start-reclip-autobrowser.bat
echo   - Run start-reclip-with-cookies.bat
echo.
echo ReClip will automatically detect and use cookies.txt
echo.
echo Press Enter to launch ReClip now, or close this window.
pause

echo Starting ReClip...
start "" "%~dp0start-reclip-autobrowser.bat"
