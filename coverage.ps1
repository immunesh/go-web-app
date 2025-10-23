# PowerShell Script for Test Coverage
# Usage: .\coverage.ps1 [package-path]
# Example: .\coverage.ps1 ./internal/handlers

param(
    [string]$Package = "./..."
)

Write-Host "`n=== Generating Test Coverage Report ===" -ForegroundColor Cyan
Write-Host "Package: $Package`n" -ForegroundColor Yellow

# Step 1: Run tests and generate coverage profile
Write-Host "Step 1: Running tests..." -ForegroundColor Green
go test -coverprofile=coverage.out $Package

if ($LASTEXITCODE -ne 0) {
    Write-Host "`n❌ Tests failed! Coverage report not generated." -ForegroundColor Red
    exit 1
}

# Step 2: Display coverage percentage
Write-Host "`nStep 2: Coverage Summary" -ForegroundColor Green
go tool cover -func=coverage.out | Select-Object -Last 1

# Step 3: Generate HTML report
Write-Host "`nStep 3: Generating HTML report..." -ForegroundColor Green
go tool cover -html=coverage.out -o coverage.html

if (Test-Path coverage.html) {
    Write-Host "✅ HTML coverage report generated: coverage.html" -ForegroundColor Green
    
    # Ask user if they want to open the report
    $open = Read-Host "`nOpen coverage report in browser? (y/n)"
    if ($open -eq 'y' -or $open -eq 'Y') {
        Start-Process coverage.html
    }
} else {
    Write-Host "❌ Failed to generate HTML report" -ForegroundColor Red
}

Write-Host "`n=== Coverage Report Complete ===`n" -ForegroundColor Cyan
