@echo off
cd /d "%~dp0frontend"
call npm install
if errorlevel 1 goto fail
call npm run dev
if errorlevel 1 goto fail
exit /b 0
:fail
echo Frontend startup failed. Check Node.js and internet access.
pause
exit /b 1
