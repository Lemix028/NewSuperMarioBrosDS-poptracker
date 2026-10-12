@echo off
setlocal
cd /d "%~dp0" || exit /b 1
py -3.13 tools\bump_version.py %*
exit /b %errorlevel%
