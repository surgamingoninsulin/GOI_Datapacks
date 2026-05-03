@echo off
setlocal

rem Always run from this script's directory.
pushd "%~dp0"

rem Ensure Python launcher exists.
where py >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python launcher py not found. Install Python and try again.
    popd
    pause
    exit /b 1
)

rem Create virtual environment if missing.
if not exist ".venv\Scripts\activate.bat" (
    echo [INFO] Creating virtual environment...
    py -m venv .venv
    if errorlevel 1 (
        echo [ERROR] Failed to create .venv
        popd
        pause
        exit /b 1
    )
)

rem Activate virtual environment.
call ".venv\Scripts\activate.bat"
if errorlevel 1 (
    echo [ERROR] Failed to activate .venv
    popd
    pause
    exit /b 1
)

rem Create requirements.txt if missing.
if not exist "requirements.txt" (
    echo [INFO] requirements.txt not found. Creating a default one...
    > "requirements.txt" (
        echo beet
    )
)

echo [INFO] Installing dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install requirements.
    popd
    pause
    exit /b 1
)

echo [INFO] Building beet project...
beet build
if errorlevel 1 (
    echo [ERROR] beet build failed.
    popd
    pause
    exit /b 1
)

echo.
echo [OK] Beet datapack successfully built.
popd
pause
