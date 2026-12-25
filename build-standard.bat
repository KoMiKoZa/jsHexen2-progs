@echo off
py -3 "%~dp0build.py" standard %*
exit /b %errorlevel%
