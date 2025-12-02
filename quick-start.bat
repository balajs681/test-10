@echo off
setlocal enabledelayedexpansion
title Event Tracker - Automatic Setup
color 0B

:auto_setup
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║                                                    ║
echo ║     EVENT TRACKER - AUTOMATIC SETUP               ║
echo ║     Setting Up Everything For You...              ║
echo ║                                                    ║
echo ╚════════════════════════════════════════════════════╝
echo.

REM STEP 1: Install Dependencies
echo.
echo [1/4] INSTALLING DEPENDENCIES...
echo ─────────────────────────────────────
echo This may take 1-2 minutes, please wait...
echo.
call install.bat
if errorlevel 1 (
    echo.
    echo ❌ Installation failed!
    echo Please check that Node.js is installed.
    echo Download from: https://nodejs.org
    echo.
    pause
    goto menu
)
echo ✓ Dependencies installed successfully!
timeout /t 2 /nobreak

REM STEP 2: MongoDB Setup Notification
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║  [2/4] MONGODB SETUP REQUIRED                      ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo Before continuing, you need to set up MongoDB.
echo.
echo EASIEST OPTION (Recommended - 5 minutes):
echo ──────────────────────────────────────────
echo 1. Go to: https://www.mongodb.com/cloud/atlas
echo 2. Sign up for FREE account
echo 3. Create a free cluster
echo 4. Get your connection string
echo 5. Open .env file in this folder
echo 6. Replace the MONGODB_URI value with your string
echo.
echo Save the .env file and come back here.
echo.
echo ADVANCED OPTION (Local MongoDB):
echo ─────────────────────────────────
echo 1. Download: https://www.mongodb.com/try/download/community
echo 2. Install MongoDB
echo 3. Start MongoDB service
echo 4. Keep .env as-is (default: localhost:27017)
echo.
echo For detailed help, read: MONGODB_SETUP.md
echo.
set /p mongo_done="Press ENTER once you've setup MongoDB: "

REM STEP 3: Start Backend Server
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║  [3/4] STARTING BACKEND SERVER                     ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo Starting the backend server...
echo This needs to stay running while you use the app.
echo.
echo 📌 DO NOT CLOSE THIS WINDOW!
echo Press Ctrl+C to stop the server.
echo.
timeout /t 3 /nobreak
cls
echo Starting server in new window...
start "Event Tracker Backend" cmd /k npm run dev
timeout /t 3 /nobreak

REM STEP 4: Open Application
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║  [4/4] OPENING APPLICATION                         ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo Your backend server is now running!
echo Opening the application in your browser...
echo.
timeout /t 2 /nobreak
start jhon.html
echo.
echo ✓ Application opened in browser!
echo.

:complete
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║  ✓ SETUP COMPLETE!                                 ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo Your Event Tracker is ready to use!
echo.
echo 📌 IMPORTANT:
echo ─────────────
echo • Keep the "Event Tracker Backend" window open
echo • The app works with or without the backend
echo • Your data saves automatically
echo • You can close this window
echo.
echo 🎯 NEXT STEPS:
echo ──────────────
echo 1. Start recording events in the app
echo 2. Data will be saved to MongoDB
echo 3. Use "Export All Data to CSV" to download records
echo.
echo 📚 NEED HELP?
echo ──────────────
echo • Read: STEP_BY_STEP.txt
echo • Read: SETUP_GUIDE.md
echo • Read: QUICK_REFERENCE.txt
echo.
pause
goto menu

:menu
cls
echo.
echo ╔════════════════════════════════════════════════════╗
echo ║   Event Tracker - Control Menu                     ║
echo ╚════════════════════════════════════════════════════╝
echo.
echo What would you like to do?
echo.
echo 1. Run Full Setup Again
echo 2. Start Backend Server Only
echo 3. Open Application
echo 4. View Setup Instructions
echo 5. Exit
echo.
set /p choice="Enter your choice (1-5): "

if "%choice%"=="1" (
    goto auto_setup
)

if "%choice%"=="2" (
    cls
    echo Starting backend server...
    echo.
    echo 📌 DO NOT CLOSE THIS WINDOW!
    echo Press Ctrl+C to stop the server.
    echo.
    start "Event Tracker Backend" cmd /k npm run dev
    goto menu
)

if "%choice%"=="3" (
    start jhon.html
    echo.
    echo Opening application in browser...
    timeout /t 2 /nobreak
    goto menu
)

if "%choice%"=="4" (
    cls
    echo ╔════════════════════════════════════════════════════╗
    echo ║   EVENT TRACKER - SETUP INSTRUCTIONS               ║
    echo ╚════════════════════════════════════════════════════╝
    echo.
    echo STEP 1: Install Dependencies
    echo ════════════════════════════
    echo This installs all required Node.js packages.
    echo Automatic - takes 1-2 minutes.
    echo.
    echo STEP 2: Setup MongoDB
    echo ════════════════════════════
    echo Choose ONE option:
    echo.
    echo   Option A - MongoDB Atlas (EASIEST):
    echo   • Go to: https://www.mongodb.com/cloud/atlas
    echo   • Create FREE account and cluster
    echo   • Get connection string
    echo   • Paste in .env file
    echo   • Takes 5 minutes
    echo.
    echo   Option B - Local MongoDB (ADVANCED):
    echo   • Download from MongoDB.com
    echo   • Install and run mongod
    echo   • Keep default .env settings
    echo   • Takes 10 minutes
    echo.
    echo For detailed help: Read MONGODB_SETUP.md
    echo.
    echo STEP 3: Start Backend Server
    echo ════════════════════════════
    echo Runs on http://localhost:5000
    echo Keep window open while using the app.
    echo.
    echo STEP 4: Open Application
    echo ════════════════════════════
    echo Double-click jhon.html or use this menu.
    echo App works offline and online!
    echo.
    echo ╔════════════════════════════════════════════════════╗
    echo ║   QUICK COMMANDS                                   ║
    echo ╚════════════════════════════════════════════════════╝
    echo.
    echo Install:        .\install.bat
    echo Start backend:  npm run dev
    echo Open app:       Double-click jhon.html
    echo.
    pause
    goto menu
)

if "%choice%"=="5" (
    exit /b 0
)

echo Invalid choice. Please try again.
timeout /t 2 /nobreak
goto menu
