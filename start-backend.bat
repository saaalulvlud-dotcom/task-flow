@echo off
cd /d "%~dp0backend"
if not exist .venv\Scripts\python.exe (
    py -m venv .venv
    if errorlevel 1 goto fail
)
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload
if errorlevel 1 goto fail
exit /b 0
:fail
echo Backend startup failed. Check Python and internet access.
pause
exit /b 1
