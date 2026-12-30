@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title Gradients - deploy

echo.
echo  Gradients by Agony Lab - deploy
echo  -------------------------------
echo.

where git >nul 2>nul
if errorlevel 1 goto :nogit

if not exist "index.html" goto :nofiles

if not exist ".git" (
  echo  Initializing repository...
  git init >nul
  git branch -M main >nul 2>nul
)

git add -A
git commit -m "Gradients - True-Arc Path Debugger" >nul 2>nul

git remote get-url origin >nul 2>nul
if errorlevel 1 (
  echo  Create an EMPTY PUBLIC repo on github.com first.
  echo  Do not add README, license or gitignore there.
  echo.
  echo  Paste its HTTPS URL, e.g. https://github.com/user/gradients.git
  echo.
  set /p REPO_URL=  Repo URL: 
  if "!REPO_URL!"=="" goto :nourl
  git remote add origin "!REPO_URL!"
)

for /f "delims=" %%i in ('git remote get-url origin') do set REPO_URL=%%i

echo.
echo  Pushing to !REPO_URL! ...
git push -u origin main
if errorlevel 1 goto :pushfail

set TMPURL=!REPO_URL:https://github.com/=!
set TMPURL=!TMPURL:.git=!
for /f "tokens=1,2 delims=/" %%a in ("!TMPURL!") do (
  set OWNER=%%a
  set REPO=%%b
)
set PAGES_URL=https://!OWNER!.github.io/!REPO!/

> og-patch.txt echo ^<meta property="og:url" content="!PAGES_URL!"^>
>> og-patch.txt echo ^<meta property="og:image" content="!PAGES_URL!og.png"^>

echo.
echo  Pushed. Two things left in the GitHub web UI:
echo.
echo  1. Repo - Settings - Pages
echo     Source: Deploy from a branch
echo     Branch: main   Folder: / (root)   Save
echo.
echo  2. Wait ~1 minute, then open:
echo     !PAGES_URL!
echo.
echo  og-patch.txt written next to index.html.
echo  Replace the existing og:image line with those two lines,
echo  bump VERSION in sw.js, then run this file again.
echo.
pause
exit /b 0

:nogit
echo  git not found. Install Git for Windows:
echo  https://git-scm.com/download/win
echo  Then run this file again.
echo.
pause
exit /b 1

:nofiles
echo  index.html not found next to this file.
echo  Put deploy.bat in the project folder.
echo.
pause
exit /b 1

:nourl
echo  No URL entered. Nothing pushed.
echo.
pause
exit /b 1

:pushfail
echo.
echo  Push failed. Usual causes:
echo  - repo not created yet, or URL typo
echo  - repo created WITH a README: run  git pull origin main --allow-unrelated-histories
echo  - not signed in: Git will open a browser window to authorize
echo.
pause
exit /b 1