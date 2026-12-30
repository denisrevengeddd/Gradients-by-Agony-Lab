@echo off
setlocal
cd /d "%~dp0"
title Gradients - vendor setup

echo.
echo  Gradients by Agony Lab - vendor setup
echo  -------------------------------------
echo.

where curl >nul 2>nul
if errorlevel 1 goto :nocurl

if not exist "vendor" mkdir "vendor"

echo  [1/2] three.min.js ...
curl -fsSL "https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js" -o "vendor\three.min.js"
if errorlevel 1 goto :fail

echo  [2/2] OrbitControls.js ...
curl -fsSL "https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.js" -o "vendor\OrbitControls.js"
if errorlevel 1 goto :fail

echo.
echo  Done. vendor\ contains:
dir /b "vendor"
echo.
echo  Next: open index.html, set export to PNG at 1200x630,
echo  save the file as og.png in this folder.
echo.
pause
exit /b 0

:nocurl
echo  curl.exe not found on this system.
goto :manual

:fail
echo.
echo  Download failed (network, proxy or antivirus).
goto :manual

:manual
echo.
echo  Manual fallback - two downloads:
echo.
echo  1. Create a folder named "vendor" next to index.html
echo  2. Open this URL, save as vendor\three.min.js
echo     https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js
echo  3. Open this URL, save as vendor\OrbitControls.js
echo     https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.js
echo.
echo  The app runs without vendor\ (CDN fallback), offline mode needs it.
echo.
pause
exit /b 1