@echo off
setlocal

set "GIT_PATH=C:\Program Files\Git\cmd\git.exe"

if not exist "%GIT_PATH%" (
    echo Git not found. Please install Git from https://git-scm.com/download/win
    pause
    exit /b 1
)

"%GIT_PATH%" add .
"%GIT_PATH%" commit -m "Update Student and Course management system"
"%GIT_PATH%" remote add origin https://github.com/vishaal2207/fullstackday1.git 2>nul
"%GIT_PATH%" push -u origin main

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo Push failed. Trying to set remote URL and push again...
    "%GIT_PATH%" remote set-url origin https://github.com/vishaal2207/fullstackday1.git
    "%GIT_PATH%" push -u origin main
)

pause
