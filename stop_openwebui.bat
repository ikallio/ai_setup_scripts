@echo off
setlocal
title Stopping Open WebUI

set "DOCKER_EXE=docker"
where docker >nul 2>&1
if errorlevel 1 (
    if exist "C:\Program Files\Docker\Docker\resources\bin\docker.exe" (
        set "DOCKER_EXE=C:\Program Files\Docker\Docker\resources\bin\docker.exe"
    ) else (
        echo Docker CLI was not found. Make sure Docker Desktop is installed.
        pause
        exit /b 1
    )
)

echo Stopping Open WebUI...
"%DOCKER_EXE%" stop open-webui >nul 2>&1
if errorlevel 1 (
    echo Could not stop open-webui. It may already be stopped or Docker Desktop is closed.
    pause
    exit /b 1
)

echo Open WebUI has been stopped.
timeout /t 2 /nobreak >nul
endlocal