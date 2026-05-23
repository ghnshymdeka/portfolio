@echo off
title Portfolio - Deploy to GitHub
color 0A

echo.
echo ========================================
echo   PORTFOLIO - DEPLOY TO GITHUB
echo ========================================
echo.

REM Move into this script's folder so commands always run from the project root
cd /d "%~dp0"

REM Check Git is installed
where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git is not installed or not in PATH.
    echo Download from https://git-scm.com/download/win and try again.
    pause
    exit /b 1
)

echo Setting up your Git identity...
echo.

REM Ask for the Gmail used to sign up for GitHub
set /p USER_EMAIL="Enter the Gmail you used for your new GitHub account: "
if "%USER_EMAIL%"=="" (
    echo [ERROR] No email entered. Aborting.
    pause
    exit /b 1
)

git config --global user.name "Ghanashyam Deka"
git config --global user.email "%USER_EMAIL%"
echo Git identity set.
echo.

REM Initialize repo only if not already a git repo
if not exist ".git" (
    echo Initializing Git repository...
    git init
    git branch -M main
) else (
    echo Repository already initialized. Skipping init.
)
echo.

REM Stage and commit everything
echo Adding files...
git add .
echo.

echo Creating commit...
git commit -m "Deploy portfolio site" 2>nul
if errorlevel 1 (
    echo Nothing new to commit, continuing...
)
echo.

REM Add remote if missing
git remote get-url origin >nul 2>nul
if errorlevel 1 (
    echo Connecting to your GitHub repo...
    git remote add origin https://github.com/ghnshymdeka/portfolio.git
) else (
    echo Remote already set, updating URL just in case...
    git remote set-url origin https://github.com/ghnshymdeka/portfolio.git
)
echo.

echo Pushing to GitHub...
echo A browser window may pop up asking you to sign in to GitHub. That is normal.
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] Push failed. Common fixes:
    echo  1. Make sure you signed in when the browser opened.
    echo  2. Make sure the repo at https://github.com/ghnshymdeka/portfolio exists and is empty.
    echo  3. If the repo already has files, run: git pull origin main --rebase  then re-run this script.
    pause
    exit /b 1
)

echo.
echo ========================================
echo   SUCCESS! Your site is on GitHub.
echo ========================================
echo.
echo Next step: deploy to Vercel.
echo  1. Go to https://vercel.com/signup
echo  2. Sign up with GitHub (use your new account)
echo  3. Click "Add New Project" - "Import" - select "portfolio"
echo  4. Click "Deploy". Done.
echo.
pause
