@echo off
title Event Tracker - Installing Dependencies
color 0A

echo ====================================================
echo   Event Tracker Application - Setup Wizard
echo ====================================================
echo.
echo This script will install all required dependencies
echo and set up your Event Tracker application.
echo.

REM Check if Node.js is installed
echo Checking for Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Node.js is not installed!
    echo.
    echo Please download and install Node.js from:
    echo https://nodejs.org/
    echo.
    echo After installation, run this script again.
    echo.
    pause
    exit /b 1
)

echo ✓ Node.js is installed
node --version
echo.

REM Check if npm is installed
echo Checking for npm...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: npm is not installed!
    echo Please reinstall Node.js
    echo.
    pause
    exit /b 1
)

echo ✓ npm is installed
npm --version
echo.

REM Install dependencies
echo.
echo Installing dependencies from package.json...
echo This may take a few minutes...
echo.

call npm install

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to install dependencies!
    echo Please check your internet connection and try again.
    echo.
    pause
    exit /b 1
)

echo.
echo ====================================================
echo ✓ Installation Complete!
echo ====================================================
echo.
echo All dependencies have been installed successfully.
echo.
echo NEXT STEPS:
echo.
echo 1. Make sure MongoDB is running:
echo    - Option A: MongoDB Local
echo      Download from: https://www.mongodb.com/try/download/community
echo      Run 'mongod' in a terminal
echo.
echo    - Option B: MongoDB Atlas (Cloud - Recommended)
echo      Create account at: https://www.mongodb.com/cloud/atlas
echo      Create a free cluster
echo      Copy connection string
echo      Update the MONGODB_URI in .env file
echo.
echo 2. Start the backend server:
echo    Run in PowerShell or Command Prompt:
echo    npm run dev
echo.
echo 3. Open the application:
echo    Open jhon.html in your web browser
echo.
echo The app will work offline or sync with backend when running!
echo.
pause
