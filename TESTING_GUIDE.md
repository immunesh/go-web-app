# Quick Test Reference Card

## 🚀 Running Tests

### All Tests
```powershell
go test ./...
```

### With Coverage
```powershell
go test -cover ./...
```

### Verbose Output
```powershell
go test -v ./...
```

### Specific Package
```powershell
# Render tests
go test -v ./internal/render

# Handler tests
go test -v ./internal/handlers

# Main tests
go test -v ./cmd/web
```

---

## 📊 Current Test Status

```
Package              Coverage    Status
----------------------------------------
cmd/web              42.6%       ✅ PASS
internal/handlers    66.2%       ✅ PASS
internal/render      82.5%       ✅ PASS
----------------------------------------
Overall              ~60%        ✅ ALL PASS
```

---

## 🏗️ Building & Running

### Build Application
```powershell
go build -o bookings.exe ./cmd/web/
```

### Run Application
```powershell
go run ./cmd/web/
```

### Run Tests Before Building
```powershell
go test ./... && go build -o bookings.exe ./cmd/web/
```

---

## 🧪 Test Files Overview

### cmd/web/
- `main_test.go` - Tests run() function
- `setup_test.go` - TestMain & myHandler
- `middleware_test.go` - CSRF & Session tests
- `routes_test.go` - Router tests

### internal/handlers/
- `setup_test.go` - Test environment
- `handlers_test.go` - GET & POST handler tests

### internal/render/
- `render_test.go` - Complete render package tests

---

## 🔑 Key Test Concepts

### Mock Objects
```go
// Mock HTTP ResponseWriter
type myWriter struct{}
func (tw *myWriter) Header() http.Header { ... }
func (tw *myWriter) WriteHeader(i int) { ... }
func (tw *myWriter) Write(b []byte) (int, error) { ... }
```

### Table-Driven Tests
```go
var tests = []struct {
    name     string
    url      string
    method   string
    expected int
}{
    {"home", "/", "GET", 200},
    {"about", "/about", "GET", 200},
}
```

### Test Assertions
```go
if result != expected {
    t.Errorf("expected %v but got %v", expected, result)
}
```

---

## 📝 Test Patterns Used

1. **TestMain Pattern** - Global setup/teardown
2. **Table-Driven Tests** - Multiple scenarios in one test
3. **Interface Satisfaction** - Type assertions with switch
4. **Mock Objects** - Fake HTTP writers/handlers
5. **Isolation** - Independent test functions

---

## ✅ Checklist Before Commit

- [ ] Run `go test ./...` - All tests pass
- [ ] Run `go test -cover ./...` - Coverage acceptable
- [ ] Run `go build ./cmd/web/` - No compilation errors
- [ ] Check for unused imports
- [ ] Update TEST_SUMMARY.md if needed

---

## 🎯 Coverage Goals

| Package | Current | Target | Status |
|---------|---------|--------|--------|
| render | 82.5% | 80%+ | ✅ Met |
| handlers | 66.2% | 70%+ | ⚠️ Close |
| cmd/web | 42.6% | 50%+ | ⚠️ Close |

---

## 🐛 Common Issues & Solutions

### Issue: Tests fail with "template not found"
**Solution:** Check pathToTemplates in test files
```go
pathToTemplates = "./../../templates"
```

### Issue: CSRF token required in POST tests
**Solution:** Comment out NoSurf in setup_test.go
```go
// mux.Use(NoSurf)  // Commented for testing
```

### Issue: Session data not available
**Solution:** Use getSession() helper
```go
r, err := getSession()
if err != nil {
    t.Error(err)
}
```

---

## 📚 Further Reading

- Go Testing Package: https://pkg.go.dev/testing
- Table-Driven Tests: https://go.dev/wiki/TableDrivenTests
- Test Coverage: https://go.dev/blog/cover
- HTTP Testing: https://pkg.go.dev/net/http/httptest

---

**Last Updated:** October 22, 2025
**Project:** Bed & Breakfast Booking System
**Test Framework:** Go standard library (testing package)
