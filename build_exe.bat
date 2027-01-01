@echo off
setlocal enableextensions
cd /d "%~dp0"
title Techshield Voice Pro - Build EXE
if not exist ".venv\Scripts\python.exe" (
  echo Run setup.bat first.
  pause
  exit /b 1
)
echo Installing the packaging tool...
".venv\Scripts\python.exe" -m uv pip install --python ".venv\Scripts\python.exe" pyinstaller
if errorlevel 1 goto fail
echo.
echo Building TechshieldVoicePro.exe, this takes a few minutes...
".venv\Scripts\python.exe" -m PyInstaller TechshieldVoicePro.spec --noconfirm
if errorlevel 1 goto fail
echo.
echo Testing the packaged app...
set "QT_QPA_PLATFORM=offscreen"
set "LVS_NO_AUDIO=1"
"dist\TechshieldVoicePro\TechshieldVoicePro.exe" --selftest
echo.
echo Done. Your app is in dist\TechshieldVoicePro\TechshieldVoicePro.exe
echo The self-test result is saved in %TEMP%\techshield_voice_pro_selftest.log
pause
exit /b 0
:fail
echo.
echo The build failed. Copy the text above and send it to the developer.
pause
exit /b 1
