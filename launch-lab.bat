@echo off
REM Launch Wi-Fi Lab in one click

REM 1️⃣ Start auto-refresh PS script in a new window
start powershell -NoExit -Command "cd '%~dp0'; .\auto-refresh.ps1"

REM 2️⃣ Start Python HTTP server in a new window
start powershell -NoExit -Command "cd '%~dp0'; python -m http.server 8000"

REM 3️⃣ Open default browser to lab page
start "" "http://localhost:8000/index.html"

echo All set! Your Wi-Fi Lab is running.
pause
