@echo off
rem Removes the mod menu again (runs install.ps1 -Uninstall).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Uninstall %*
pause
