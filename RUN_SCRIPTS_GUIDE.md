# Build and Run Scripts Documentation

## 📜 Overview

This project includes convenient build and run scripts to simplify starting the application without typing long commands.

---

## 🚀 Quick Start

### Windows
```batch
run.bat
```

### Mac/Linux
```bash
./run.sh
```

---

## 📝 What These Scripts Do

Both scripts perform two actions:

1. **Build** - Compile the application into an executable
2. **Run** - Start the application if build succeeds

### Windows (run.bat)
```batch
go build -o bookings.exe ./cmd/web
bookings.exe
```

### Mac/Linux (run.sh)
```bash
go build -o bookings ./cmd/web && ./bookings
```

---

## ⚙️ How It Works

### The Problem Before

**Manual Command (Complex):**
```powershell
# Windows - Very long command!
go run ./cmd/web/main.go ./cmd/web/routes.go ./cmd/web/middleware.go

# Or even longer if you list all files
go run cmd/web/main.go cmd/web/routes.go cmd/web/middleware.go cmd/web/setup_test.go ...
```

**Issues:**
- ❌ Can't use wildcards with `go run` (includes test files)
- ❌ Must list every non-test file
- ❌ Error-prone typing
- ❌ Annoying to remember

### The Solution Now

**Simple Command:**
```batch
# Windows
run.bat

# Mac/Linux
./run.sh
```

**Benefits:**
- ✅ One simple command
- ✅ `go build` automatically excludes test files
- ✅ Safer - won't run if build fails
- ✅ Easy to remember

---

## 🔍 How go build is Smarter

### go run vs go build

| Feature | go run | go build |
|---------|--------|----------|
| Includes test files | ❌ Yes (if using `*.go`) | ✅ No (automatically excludes) |
| Can use directory | ❌ No | ✅ Yes |
| Creates executable | ❌ No (temporary) | ✅ Yes (permanent) |
| Good for scripts | ❌ No | ✅ Yes |

### Example:

```bash
# ❌ This FAILS - includes test files
go run ./cmd/web/*.go

# ✅ This WORKS - excludes test files automatically
go build ./cmd/web
```

---

## 🛡️ Error Handling

### Windows (run.bat)

The script checks if the build succeeded before running:

```batch
go build -o bookings.exe ./cmd/web

if %errorlevel% neq 0 (
    echo Build failed!
    exit /b %errorlevel%
)

bookings.exe
```

**Behavior:**
- Build succeeds → Runs the application
- Build fails → Shows error, stops (doesn't run old version)

### Mac/Linux (run.sh)

Uses `&&` operator for the same safety:

```bash
go build -o bookings ./cmd/web && ./bookings
```

**Behavior:**
- Build succeeds → Runs the application
- Build fails → Stops (doesn't run old version)

---

## 📂 Generated Files

Running the scripts creates executable files:

### Windows
```
bookings.exe
```

### Mac/Linux
```
bookings
```

**Note:** These files can be safely deleted. They're rebuilt each time you run the script.

---

## 🎯 Usage Examples

### Starting the Application

**Windows:**
```powershell
PS C:\...\web-app> .\run.bat
Building application...
Starting application...
Starting application on port :8080
```

**Mac/Linux:**
```bash
$ ./run.sh
Starting application on port :8080
```

### If Build Fails

**Windows:**
```powershell
PS C:\...\web-app> .\run.bat
Building application...
# cmd\web\handlers.go:123: undefined: someVariable
Build failed!
```

**Mac/Linux:**
```bash
$ ./run.sh
# cmd/web/handlers.go:123: undefined: someVariable
# Build stops, doesn't run
```

---

## 🔧 Troubleshooting

### Windows: "Cannot run script"

**Problem:** PowerShell execution policy

**Solution:**
```powershell
# Option 1: Run as batch file (already works)
.\run.bat

# Option 2: If using PowerShell, change policy
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Mac/Linux: "Permission denied"

**Problem:** Script not executable

**Solution:**
```bash
chmod +x run.sh
./run.sh
```

### Build Succeeds but Application Crashes

**Problem:** Runtime error (not compile-time)

**Check:**
- Database connections
- Environment variables
- Port availability (8080)
- Template files exist

---

## 🎨 Customization

### Change Output File Name

**Windows (run.bat):**
```batch
go build -o my-app.exe ./cmd/web
my-app.exe
```

**Mac/Linux (run.sh):**
```bash
go build -o my-app ./cmd/web && ./my-app
```

### Change Port

Edit `cmd/web/main.go`:
```go
const portNumber = ":8080"  // Change to ":3000" or whatever
```

### Add Build Flags

**For smaller executables:**
```bash
go build -ldflags="-s -w" -o bookings ./cmd/web
```

**For race detection:**
```bash
go build -race -o bookings ./cmd/web
```

---

## 📋 Alternative Commands

If you prefer not to use scripts:

### Build Only
```bash
go build -o bookings.exe ./cmd/web
```

### Build and Run Manually
```bash
# Build
go build -o bookings.exe ./cmd/web

# Run
./bookings.exe
```

### Clean Build
```bash
# Remove old executable
rm bookings.exe  # Windows: del bookings.exe

# Build fresh
go build -o bookings.exe ./cmd/web
```

---

## 🔄 Development Workflow

### Typical Development Session

1. **Make code changes**
   ```
   Edit handlers.go, templates, etc.
   ```

2. **Run tests**
   ```powershell
   go test ./...
   ```

3. **Build and run**
   ```powershell
   .\run.bat
   ```

4. **Test in browser**
   ```
   http://localhost:8080
   ```

5. **Stop application**
   ```
   Ctrl+C
   ```

6. **Repeat**

---

## 🆚 Comparison: Old vs New

### Before (Manual)

```powershell
# Every time you want to run:
go run ./cmd/web/main.go ./cmd/web/routes.go ./cmd/web/middleware.go
```

**Time:** ~30 seconds typing  
**Error Rate:** High (typos, forgetting files)  
**Frustration:** Maximum 😤

### After (Scripts)

```powershell
# Every time you want to run:
.\run.bat
```

**Time:** 2 seconds typing  
**Error Rate:** Zero  
**Frustration:** None 😊

---

## 🎯 Best Practices

### ✅ DO:
- Use the scripts for daily development
- Test your code before running
- Check for build errors in the output
- Stop the server (Ctrl+C) before rebuilding

### ❌ DON'T:
- Modify scripts to skip error checking
- Run multiple instances (port conflicts)
- Ignore build warnings
- Commit the generated executables to git

---

## 📚 Additional Resources

### Related Files
- `cmd/web/main.go` - Application entry point
- `cmd/web/routes.go` - Route definitions
- `cmd/web/middleware.go` - Middleware functions

### Related Commands
```bash
# Build for production
go build -ldflags="-s -w" ./cmd/web

# Run tests
go test ./...

# Check coverage
go test -cover ./...

# Format code
go fmt ./...
```

---

## 🎊 Summary

| Aspect | Details |
|--------|---------|
| **Windows Script** | `run.bat` |
| **Mac/Linux Script** | `run.sh` |
| **Command** | `./run.bat` or `./run.sh` |
| **What it does** | Builds and runs the application |
| **Build tool** | `go build` (excludes test files) |
| **Safety** | Won't run if build fails |
| **Output** | `bookings.exe` (Windows) or `bookings` (Mac/Linux) |

---

## 🚀 Get Started Now!

**Just run:**
```powershell
# Windows
.\run.bat

# Mac/Linux
./run.sh
```

**Your application will be running on http://localhost:8080** 🎉

---

**Last Updated:** October 22, 2025  
**Project:** Bed & Breakfast Booking System
