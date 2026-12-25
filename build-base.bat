@echo off
py -3 "%~dp0build.py" base %*
exit /b %errorlevel%
