@echo off
setlocal enableextensions
cd /d "%~dp0"
title Techshield Voice Pro - Setup
echo.
echo ===== Techshield Voice Pro : one-time setup =====
echo.
where python >nul 2>nul
if errorlevel 1 goto nopython
set "DATA_ROOT=%~dp0data"
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "if (Test-Path 'D:\') { $d = Get-PSDrive D; if ($d.Free -ge 5GB) { if ((Test-Path 'D:\LocalVoiceStudio') -and -not (Test-Path 'D:\TechshieldVoicePro')) { 'D:\LocalVoiceStudio' } else { 'D:\TechshieldVoicePro' } } }"`) do set "DATA_ROOT=%%i"
set "UV_CACHE_DIR=%DATA_ROOT%\Cache\uv"
set "UV_PYTHON_INSTALL_DIR=%DATA_ROOT%\Cache\python"
set "UV_LINK_MODE=copy"
if not exist "%DATA_ROOT%\Cache" mkdir "%DATA_ROOT%\Cache"
echo [1/3] Installing the uv tool...
python -m pip install --user --upgrade uv
if errorlevel 1 goto fail
echo.
echo [2/3] Creating the app environment with Python 3.12...
python -m uv venv --python 3.12 --allow-existing .venv
if errorlevel 1 goto fail
echo.
echo [3/3] Installing app packages...
python -m uv pip install --python ".venv\Scripts\python.exe" -r requirements-app.txt
if errorlevel 1 goto fail
echo.
echo Setup finished. Double-click run.bat to start Techshield Voice Pro.
echo Your data folder is: %DATA_ROOT%
pause
exit /b 0
:nopython
echo Python was not found on PATH.
echo Install Python from python.org, tick "Add python.exe to PATH", then run setup.bat again.
pause
exit /b 1
:fail
echo.
echo Setup failed. Check your internet connection, then run setup.bat again.
echo If it keeps failing, copy the text above and send it to the developer.
pause
exit /b 1
