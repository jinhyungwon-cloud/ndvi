@echo off
setlocal
cd /d %~dp0

echo ======================================================================
echo  KOMPSAT Satellite Data Processor Started
echo ======================================================================

if not exist "venv" (
    echo [INFO] venv not found. Creating...
    python -m venv venv
)

if not exist "venv\Scripts\python.exe" (
    echo [ERROR] Python not found or venv creation failed.
    pause
    exit /b 1
)

echo.
echo Checking packages...
venv\Scripts\python.exe -c "import osgeo; import numpy" >nul 2>&1
if errorlevel 1 (
    echo [INFO] Missing libraries. Updating venv...
    venv\Scripts\python.exe -m pip install numpy
    venv\Scripts\python.exe -m pip install https://github.com/cgohlke/geospatial-wheels/releases/download/v2026.2.26/GDAL-3.12.2-cp312-cp312-win_amd64.whl
)

echo.
echo Executing GUI...
echo.

venv\Scripts\python.exe kompsat_gui.py

if errorlevel 1 (
    echo.
    echo [ERROR] GUI execution failed.
    pause
)

endlocal
exit /b 0
