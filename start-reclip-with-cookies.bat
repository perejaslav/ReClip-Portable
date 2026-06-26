@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo ReClip Portable - Cookie Configuration
echo ========================================
echo.

rem Check for existing cookies.txt
if exist "cookies.txt" (
    echo [INFO] Found cookies.txt in project folder!
    echo        This is the MOST RELIABLE method.
    echo        ReClip will use this file automatically.
    echo.
    echo Found cookies.txt - using file-based method.
    echo.
    goto START_APP
)

echo No cookies.txt found. Choose your preferred method:
echo.
echo METHOD 1 - Cookie File (MOST RELIABLE, RECOMMENDED)
echo   - Works with all browsers
echo   - No encryption issues (DPAPI errors)
echo   - Use browser extension to export cookies
echo.
echo METHOD 2 - Direct Browser Access
echo   - Quick setup but may fail on Windows (DPAPI errors)
echo   - Requires browser to be closed
echo.
echo   1. Use cookies.txt file (Recommended) - I'll show you how
echo   2. Use direct browser access
echo   0. Don't use cookies (normal mode)
echo.
set /p METHOD_CHOICE="Enter your choice [1, 2, 0]: "

if "%METHOD_CHOICE%"=="1" goto SHOW_COOKIE_FILE_GUIDE
if "%METHOD_CHOICE%"=="2" goto BROWSER_SELECT
if "%METHOD_CHOICE%"=="0" (
    set "RECLIP_COOKIES_BROWSER="
    goto START_APP
)

rem Default: show guide
goto SHOW_COOKIE_FILE_GUIDE


:SHOW_COOKIE_FILE_GUIDE
echo.
echo ========================================
echo How to create cookies.txt (Recommended)
echo ========================================
echo.
echo Step 1: Install browser extension
echo   Chrome/Edge: "Get cookies.txt LOCALLY"
echo   Firefox: "Export Cookies" or "cookies.txt"
echo.
echo Step 2: Visit YouTube and log in
echo   Make sure you're logged into your account
echo.
echo Step 3: Export cookies
echo   - Click the extension icon
echo   - Click "Export" or "Export Cookies"
echo   - Choose "Netscape" format if asked
echo   - Save the file
echo.
echo Step 4: Copy to ReClip folder
echo   Copy the exported file to:
echo   %CD%\cookies.txt
echo.
echo Step 5: Restart this script
echo   After placing cookies.txt, run this script again
echo.
echo ========================================
echo.
echo What would you like to do now?
echo   1. I already have cookies.txt - let me copy it
echo   2. Use direct browser access instead (Method 2)
echo   3. Exit and follow the guide
echo.
set /p NEXT_STEP="Enter your choice [1-3]: "

if "%NEXT_STEP%"=="1" (
    echo.
    echo Please enter the full path to your cookies.txt file:
    echo Example: C:\Users\YourName\Downloads\cookies-youtube.com.txt
    set /p COOKIE_SOURCE_PATH="Path: "
    if exist "%COOKIE_SOURCE_PATH%" (
        copy "%COOKIE_SOURCE_PATH%" "%CD%\cookies.txt"
        echo.
        echo [SUCCESS] cookies.txt copied to project folder!
        goto START_APP
    ) else (
        echo.
        echo [ERROR] File not found: %COOKIE_SOURCE_PATH%
        pause
        goto SHOW_COOKIE_FILE_GUIDE
    )
)

if "%NEXT_STEP%"=="2" goto BROWSER_SELECT
if "%NEXT_STEP%"=="3" (
    echo.
    echo Exiting. Follow the guide above and restart this script.
    pause
    exit /b 0
)

goto SHOW_COOKIE_FILE_GUIDE


:BROWSER_SELECT
echo.
echo Choose your browser:
echo   1. Chrome
echo   2. Firefox
echo   3. Edge
echo   4. Brave
echo   5. Opera
echo   6. Vivaldi
echo   7. Safari (macOS only)
echo   0. Back to menu
echo.
set /p BROWSER_CHOICE="Enter your choice [1-7, 0]: "

if "%BROWSER_CHOICE%"=="0" goto SHOW_COOKIE_FILE_GUIDE
if "%BROWSER_CHOICE%"=="1" set "RECLIP_COOKIES_BROWSER=chrome"
if "%BROWSER_CHOICE%"=="2" set "RECLIP_COOKIES_BROWSER=firefox"
if "%BROWSER_CHOICE%"=="3" set "RECLIP_COOKIES_BROWSER=edge"
if "%BROWSER_CHOICE%"=="4" set "RECLIP_COOKIES_BROWSER=brave"
if "%BROWSER_CHOICE%"=="5" set "RECLIP_COOKIES_BROWSER=opera"
if "%BROWSER_CHOICE%"=="6" set "RECLIP_COOKIES_BROWSER=vivaldi"
if "%BROWSER_CHOICE%"=="7" set "RECLIP_COOKIES_BROWSER=safari"

if defined RECLIP_COOKIES_BROWSER (
    echo.
    echo Using cookies from: %RECLIP_COOKIES_BROWSER%
    echo [IMPORTANT] Please CLOSE your browser completely before continuing!
    echo Many browsers lock their cookie database while running.
    pause
) else (
    echo.
    echo Running in normal mode (no cookies)
)


:START_APP
echo.
echo Starting ReClip Portable...
echo Open in browser: http://127.0.0.1:8899
echo.

if exist "cookies.txt" (
    echo Cookie method: File-based (cookies.txt)
) else if defined RECLIP_COOKIES_BROWSER (
    echo Cookie method: Direct browser (%RECLIP_COOKIES_BROWSER%)
) else (
    echo Cookie method: None
)
echo.

if not exist "python\python.exe" (
  echo ERROR: python\python.exe not found.
  echo This file must be placed inside the ReClip-Portable folder.
  pause
  exit /b 1
)

if not exist "app\app.py" (
  echo ERROR: app\app.py not found.
  echo This file must be placed inside the ReClip-Portable folder.
  pause
  exit /b 1
)

set "PATH=%CD%\python;%CD%\python\Scripts;%CD%\ffmpeg\bin;%PATH%"
set "PYTHON=%CD%\python\python.exe"
set "FFMPEG_LOCATION=%CD%\ffmpeg\bin"
set "URL=http://127.0.0.1:8899"

rem Open browser in a separate background process after a short delay.
start "" cmd /c "timeout /t 2 /nobreak >nul & start "" "%URL%""

cd /d "%CD%\app"
"%PYTHON%" app.py

echo.
echo ReClip stopped.
pause
