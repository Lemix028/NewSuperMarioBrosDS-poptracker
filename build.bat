@echo off
setlocal
cd /d "%~dp0" || exit /b 1
py -3.13 tools\build.py --release %*
if errorlevel 1 (
    echo PopTracker build failed.
    exit /b 1
)
echo PopTracker build complete.
