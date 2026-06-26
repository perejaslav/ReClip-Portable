@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo ReClip Portable - With Browser Cookies
echo ========================================
echo.
echo This mode uses cookies from your browser to:
echo - Bypass YouTube "Sign in to confirm you're not a bot"
echo - Download videos from sites requiring authentication
echo - Download age-restricted content
echo.
echo Choose your browser:
echo   1. Chrome
echo   2. Firefox
echo   3. Edge
echo   4. Brave
echo   5. Opera
echo   6. Vivaldi
echo   7. Safari (macOS only)
echo   0. Don't use cookies (normal mode)
echo.
set /p BROWSER_CHOICE="Enter your choice [1-7, 0]: "

if "%BROWSER_CHOICE%"=="1" set "RECLIP_COOKIES_BROWSER=chrome"
if "%BROWSER_CHOICE%"=="2" set "RECLIP_COOKIES_BROWSER=firefox"
if "%BROWSER_CHOICE%"=="3" set "RECLIP_COOKIES_BROWSER=edge"
if "%BROWSER_CHOICE%"=="4" set "RECLIP_COOKIES_BROWSER=brave"
if "%BROWSER_CHOICE%"=="5" set "RECLIP_COOKIES_BROWSER=opera"
if "%BROWSER_CHOICE%"=="6" set "RECLIP_COOKIES_BROWSER=vivaldi"
if "%BROWSER_CHOICE%"=="7" set "RECLIP_COOKIES_BROWSER=safari"
if "%BROWSER_CHOICE%"=="0" set "RECLIP_COOKIES_BROWSER="

if defined RECLIP_COOKIES_BROWSER (
    echo.
    echo Using cookies from: %RECLIP_COOKIES_BROWSER%
    echo Note: Your browser should be closed for this to work properly.
) else (
    echo.
    echo Running in normal mode (no cookies)
)

echo.
echo Starting ReClip Portable...
echo Open in browser: http://127.0.0.1:8899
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
