@echo off
py -3 "%~dp0build.py" base111 %*
exit /b %errorlevel%
