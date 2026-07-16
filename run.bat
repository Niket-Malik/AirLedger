@echo off
setlocal
chcp 65001 >nul

where python >nul 2>&1
if %ERRORLEVEL% equ 0 (set HAS_PY=1) else (set HAS_PY=0)
where npm >nul 2>&1
if %ERRORLEVEL% equ 0 (set HAS_NPM=1) else (set HAS_NPM=0)

if "%HAS_PY%"=="1" (
    cd /d "%~dp0backend"
    if not exist venv python -m venv venv
    call venv\Scripts\activate
    pip install -r requirements.txt >nul
    if not exist model\aqi_regressor.joblib python train.py
    start "Backend" cmd /c "call venv\Scripts\activate && python app.py"
)

if "%HAS_NPM%"=="1" (
    cd /d "%~dp0frontend"
    if not exist node_modules call npm install >nul
    start "Frontend" cmd /c "npm run dev"
)

echo AirLedger is starting...
if "%HAS_PY%"=="1" echo Backend: http://localhost:5000
if "%HAS_NPM%"=="1" (
    echo Frontend: http://localhost:5173
    timeout /t 3 /nobreak >nul
    start http://localhost:5173
)
