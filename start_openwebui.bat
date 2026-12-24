@echo off
setlocal
title Open WebUI Launcher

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

echo Starting Open WebUI...
"%DOCKER_EXE%" info >nul 2>&1
if errorlevel 1 goto :start_docker
goto :start_container

:start_docker
echo Starting Docker Desktop, please wait...
if exist "C:\Program Files\Docker\Docker\Docker Desktop.exe" (
    start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
)

:wait_docker
timeout /t 3 /nobreak >nul
"%DOCKER_EXE%" info >nul 2>&1
if errorlevel 1 goto :wait_docker

:start_container
"%DOCKER_EXE%" start open-webui >nul 2>&1
if errorlevel 1 (
    echo Could not start the "open-webui" container. Check Docker Desktop -> Containers.
    pause
    exit /b 1
)

echo Waiting for Open WebUI to respond on http://localhost:3000...
:wait_web
timeout /t 2 /nobreak >nul
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost:3000' -UseBasicParsing -TimeoutSec 2; if ($r.StatusCode -lt 500) { exit 0 } else { exit 1 } } catch { exit 1 }" >nul 2>&1
if errorlevel 1 goto :wait_web

start "" "http://localhost:3000"
endlocal