@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"

echo ========================================================
echo   Private Display - System Requirement Check
echo ========================================================

set "NEED_ACTION=0"
set "MISSING_VCREDIST=0"
set "MISSING_RUNTIME=0"
set "MISSING_MODEL=0"
set "MISSING_EXE=0"
set "MODE=NONE"
set "RELEASE_URL=https://github.com/ritwikshukla2208-ops/private-display/releases/latest/download/PrivateDisplay.exe"

if exist "%~dp0PrivateDisplay.exe" (
    set "MODE=EXE"
) else if exist "%~dp0screen_privacy.pyc" (
    set "MODE=PYC"
) else (
    set "MODE=EXE"
    set "MISSING_EXE=1"
)

if not exist "%SystemRoot%\System32\vcruntime140.dll" set "MISSING_VCREDIST=1"
if not exist "%SystemRoot%\System32\msvcp140.dll" set "MISSING_VCREDIST=1"

if "!MODE!"=="PYC" (
    if not exist ".venv\Scripts\python.exe" set "MISSING_RUNTIME=1"
    if not exist "models\face_landmarker.task" set "MISSING_MODEL=1"
    if "!MISSING_RUNTIME!"=="0" (
        ".venv\Scripts\python.exe" -c "import cv2, mediapipe, numpy" >nul 2>nul
        if !errorlevel! neq 0 set "MISSING_RUNTIME=1"
    )
)

powershell -NoProfile -Command "if ((Get-PnpDevice -Class Camera -Status OK -ErrorAction SilentlyContinue).Count -eq 0) { exit 1 }" >nul 2>nul
if !errorlevel! neq 0 (
    echo [WARN] No active camera device reported by Windows Plug and Play.
)

if "!MISSING_VCREDIST!"=="1" (
    echo [MISSING] Microsoft Visual C++ Redistributable x64
    set "NEED_ACTION=1"
)
if "!MISSING_EXE!"=="1" (
    echo [MISSING] PrivateDisplay.exe standalone application
    set "NEED_ACTION=1"
)
if "!MODE!"=="PYC" (
    if "!MISSING_RUNTIME!"=="1" (
        echo [MISSING] Python 3.11 virtual environment and AI vision packages ^(mediapipe, opencv-python, numpy^)
        set "NEED_ACTION=1"
    )
    if "!MISSING_MODEL!"=="1" (
        echo [MISSING] Face Landmarker model ^(models\face_landmarker.task^)
        set "NEED_ACTION=1"
    )
)

if "!NEED_ACTION!"=="0" goto :launch

echo.
choice /C YN /N /M "Missing requirements detected. Permission to download and install them automatically? [Y/N]: "
if errorlevel 2 (
    echo Setup cancelled by user.
    pause
    exit /b 1
)

if "!MISSING_VCREDIST!"=="1" (
    echo Downloading Microsoft Visual C++ Redistributable x64...
    curl.exe -fL "https://aka.ms/vs/17/release/vc_redist.x64.exe" -o "%TEMP%\vc_redist.x64.exe"
    if !errorlevel! neq 0 goto :err
    echo Installing Microsoft Visual C++ Redistributable x64...
    "%TEMP%\vc_redist.x64.exe" /install /passive /norestart
    if !errorlevel! neq 0 if !errorlevel! neq 3010 goto :err
)

if "!MISSING_EXE!"=="1" (
    echo Downloading PrivateDisplay.exe...
    curl.exe -fL "!RELEASE_URL!" -o "%~dp0PrivateDisplay.exe"
    if !errorlevel! neq 0 goto :err
)

if "!MODE!"=="PYC" if "!MISSING_RUNTIME!"=="1" (
    where uv >nul 2>nul
    if !errorlevel! equ 0 (
        if not exist ".venv\Scripts\python.exe" (
            uv venv .venv --python 3.11
            if !errorlevel! neq 0 goto :err
        )
        uv pip install --python .venv\Scripts\python.exe -r requirements.txt
        if !errorlevel! neq 0 goto :err
    ) else (
        py -3.11 --version >nul 2>nul
        if !errorlevel! neq 0 (
            where winget >nul 2>nul
            if !errorlevel! neq 0 goto :err
            echo Installing Python 3.11 via winget...
            winget install --id Python.Python.3.11 -e --silent --accept-package-agreements --accept-source-agreements
            if !errorlevel! neq 0 goto :err
        )
        if not exist ".venv\Scripts\python.exe" (
            py -3.11 -m venv .venv
            if !errorlevel! neq 0 goto :err
        )
        ".venv\Scripts\python.exe" -m pip install -r requirements.txt
        if !errorlevel! neq 0 goto :err
    )
)

if "!MODE!"=="PYC" if "!MISSING_MODEL!"=="1" (
    if not exist "models" mkdir "models"
    echo Downloading Face Landmarker model...
    curl.exe -fL "https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task" -o "models\face_landmarker.task"
    if !errorlevel! neq 0 goto :err
)

:launch
echo All requirements verified. Starting Private Display...
if "!MODE!"=="EXE" (
    "%~dp0PrivateDisplay.exe"
    if !errorlevel! neq 0 goto :err
    exit /b 0
)
if "!MODE!"=="PYC" (
    ".venv\Scripts\python.exe" screen_privacy.pyc --full --camera auto
    if !errorlevel! neq 0 goto :err
    exit /b 0
)

:err
echo.
echo Process exited with error code %errorlevel%. See details above.
pause
exit /b 1
