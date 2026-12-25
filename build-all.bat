@echo off
py -3 "%~dp0build.py" all %*
exit /b %errorlevel%
