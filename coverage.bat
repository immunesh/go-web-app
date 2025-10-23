@echo off
REM Quick Coverage Script for Windows
REM Usage: coverage.bat [package]
REM Example: coverage.bat .\internal\handlers

setlocal

set PACKAGE=%1
if "%PACKAGE%"=="" set PACKAGE=./...

echo.
echo === Generating Test Coverage Report ===
echo Package: %PACKAGE%
echo.

echo Step 1: Running tests...
go test -coverprofile=coverage.out %PACKAGE%

if errorlevel 1 (
    echo.
    echo [ERROR] Tests failed! Coverage report not generated.
    exit /b 1
)

echo.
echo Step 2: Generating HTML report...
go tool cover -html=coverage.out -o coverage.html

if exist coverage.html (
    echo [SUCCESS] HTML coverage report generated: coverage.html
    echo.
    start coverage.html
) else (
    echo [ERROR] Failed to generate HTML report
)

echo.
echo === Coverage Report Complete ===
echo.

endlocal
