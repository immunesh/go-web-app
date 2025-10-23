@echo off
REM Build and run the Bed & Breakfast booking application
REM This script compiles the application and runs it if compilation succeeds

echo Building application...
go build -o bookings.exe ./cmd/web

if %errorlevel% neq 0 (
    echo Build failed!
    exit /b %errorlevel%
)

echo Starting application...
bookings.exe
