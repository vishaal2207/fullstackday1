@echo off
"C:\Program Files\Git\cmd\git.exe" add .
"C:\Program Files\Git\cmd\git.exe" commit -m "Update project"
"C:\Program Files\Git\cmd\git.exe" remote add origin https://github.com/vishaal2207/fullstackday1.git 2>nul
"C:\Program Files\Git\cmd\git.exe" push -u origin main
pause
