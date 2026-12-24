@echo off
title Open WebUI Launcher
echo Starting Open WebUI...

:: Check if Docker Desktop is running; if not, launch it and wait
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting Docker Desktop, please wait...
    start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    :wait_docker
    timeout /t 3 /nobreak >nul
    docker info >nul 2>&1
    if %errorlevel% neq 0 goto wait_docker
)

:: Start the Open WebUI container
docker start open-webui >nul 2>&1

:: Give the web server a moment to wake up, then open the browser
timeout /t 3 /nobreak >nul
start http://localhost:3000