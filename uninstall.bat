@echo off
rem Entfernt das Mod-Menue wieder (ruft install.ps1 -Uninstall auf).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Uninstall %*
pause
