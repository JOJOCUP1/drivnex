@echo off
setlocal
cd /d "%~dp0"
if not exist ".env" (
 echo Copy .env.example to .env and set the service credentials first.
 pause
 exit /b 1
)
call flutter pub get
if errorlevel 1 (
 pause
 exit /b 1
)
call flutter run
if errorlevel 1 pause
