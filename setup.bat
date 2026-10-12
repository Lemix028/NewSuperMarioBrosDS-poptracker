@echo off
setlocal
cd /d "%~dp0" || exit /b 1
py -3.13 -m pip install -r requirements-build.txt
if errorlevel 1 exit /b 1
echo Setup complete. Run build.bat to create the PopTracker pack.
