@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install.ps1"
set "installer_status=%errorlevel%"
pause
exit /b %installer_status%
