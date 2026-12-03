@echo off
rem Installiert das Mod-Menue per Doppelklick (ruft install.ps1 auf).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" %*
pause
