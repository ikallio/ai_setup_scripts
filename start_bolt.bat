@echo off
title Bolt App Builder (Keep this window open while using the app)
cd /d "%USERPROFILE%\bolt.diy"

echo Starting Bolt App Builder...
echo Please wait a few seconds for your browser to open automatically.
echo.

:: Launch the browser after a 5-second delay so the server can start
start "" cmd /c "timeout /t 5 /nobreak >nul && start http://localhost:5173"

:: Start bolt.diy dev server
pnpm run dev

pause
