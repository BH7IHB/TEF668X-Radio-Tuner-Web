@echo off
cd /d "%~dp0"
start "TEF668X Radio Tuner Web Host Server" cmd /k python serve.py
timeout /t 1 /nobreak >nul
start "" "http://localhost:8000/index.html?v=%RANDOM%"
