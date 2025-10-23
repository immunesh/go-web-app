# Quick Coverage Commands Reference

## 🚀 One-Line Commands

### Check Coverage Percentage
```powershell
# Handlers
go test -cover ./internal/handlers

# Render
go test -cover ./internal/render

# All packages
go test -cover ./...
```

### Generate HTML Report (2 steps)
```powershell
# Step 1: Create profile
go test -coverprofile=coverage.out ./internal/handlers

# Step 2: Generate HTML
go tool cover -html=coverage.out -o coverage.html
```

## 📜 Using Scripts

### PowerShell Script
```powershell
# Handlers package
.\coverage.ps1 ./internal/handlers

# Render package
.\coverage.ps1 ./internal/render

# All packages
.\coverage.ps1
```

### Batch File
```batch
coverage.bat .\internal\handlers
coverage.bat .\internal\render
```

## 📊 Current Coverage

```
Package              Coverage    Status
─────────────────────────────────────────
internal/render      82.5%       ✅ Excellent
internal/handlers    66.2%       ⚠️  Good
cmd/web              42.6%       ⚠️  Acceptable
internal/forms       0.0%        ❌ No tests
```

## 🎯 Quick Analysis

### View Coverage by Function
```powershell
go test -coverprofile=coverage.out ./internal/handlers
go tool cover -func=coverage.out
```

### Open HTML Report
```powershell
start coverage.html
```

## 🔧 Troubleshooting

### Error: "coverage.out: no such file"
**Solution:** Run `go test -coverprofile=coverage.out` first

### Error: "cannot load coverage profile"
**Solution:** Make sure tests pass before generating coverage

### Coverage shows 0%
**Solution:** Check that test file names end with `_test.go`

## 💡 Tips

- Focus on **RED** areas in HTML report
- Ignore **GRAY** (comments, imports)
- **GREEN** = well tested
- Aim for 70%+ overall coverage
- 80%+ for critical packages

## 📂 Output Files

- `coverage.out` - Coverage profile (binary)
- `coverage.html` - HTML report (human-readable)

These files can be safely deleted and regenerated anytime.

## 🎨 HTML Report Colors

- 🟢 **GREEN** = Tested code
- 🔴 **RED** = Untested code
- ⚪ **GRAY** = Not tracked (declarations, comments)
