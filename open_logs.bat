@echo off
set "DATA_ROOT=%~dp0data"
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "if (Test-Path 'D:\') { $d = Get-PSDrive D; if ($d.Free -ge 5GB) { if ((Test-Path 'D:\LocalVoiceStudio') -and -not (Test-Path 'D:\TechshieldVoicePro')) { 'D:\LocalVoiceStudio' } else { 'D:\TechshieldVoicePro' } } }"`) do set "DATA_ROOT=%%i"
if not exist "%DATA_ROOT%\Logs" mkdir "%DATA_ROOT%\Logs"
start "" explorer "%DATA_ROOT%\Logs"
