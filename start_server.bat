@echo off
echo Starting Real Estate CRM Server...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo Error: Python is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if MySQL is running
echo Checking MySQL connection...
python -c "import mysql.connector; mysql.connector.connect(host='localhost', user='root', password='root')" >nul 2>&1
if errorlevel 1 (
    echo Warning: MySQL connection failed. Make sure MySQL is running.
    echo Continuing anyway...
)

REM Kill any existing Python processes on port 5000
echo Checking for existing processes on port 5000...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :5000') do (
    echo Killing process %%a
    taskkill /f /pid %%a >nul 2>&1
)

REM Start the Flask server
echo Starting Flask server...
echo Server will be available at: http://localhost:5000
echo Press Ctrl+C to stop the server
echo.
python app.py

pause
