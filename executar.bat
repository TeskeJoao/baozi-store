@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '%~dp0executar.ps1' *>&1 | Tee-Object -FilePath '%~dp0executar.log'"
pause
