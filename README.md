# Go Web Application - Learning Project

A modern web application built with Go, demonstrating enterprise-level patterns and best practices.

## 🚀 Features

- **Chi Router**: Fast and lightweight HTTP router with middleware support
- **Session Management**: Secure cookie-based sessions using SCS package
- **CSRF Protection**: NoSurf middleware for cross-site request forgery protection
- **Template Engine**: Go's html/template with layout inheritance
- **Template Caching**: Performance optimization with template pre-parsing
- **Middleware Stack**: Recoverer, NoSurf, SessionLoad for robust request handling
- **Repository Pattern**: Clean architecture with dependency injection
- **Bootstrap UI**: Responsive design with Bootstrap 4.6

## 📁 Project Structure

```
web-app/
├── cmd/web/              # Application entry point
│   ├── main.go          # Server initialization
│   ├── routes.go        # Route definitions
│   └── middleware.go    # Custom middleware
├── pkg/
│   ├── config/          # Application configuration
│   ├── handlers/        # HTTP request handlers
│   ├── models/          # Data structures
│   └── render/          # Template rendering engine
├── templates/           # HTML templates
│   ├── *.page.tmpl     # Page templates
│   └── *.layout.tmpl   # Layout templates
├── go.mod              # Go module dependencies
└── go.sum              # Dependency checksums
```

## 🛠️ Technologies Used

- **Go 1.15+**
- **Chi v5** - HTTP router
- **SCS v2** - Session management
- **NoSurf** - CSRF protection
- **Bootstrap 4.6** - Frontend framework

## ⚙️ Installation

1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/go-web-app.git
cd go-web-app
```

2. Install dependencies:
```bash
go mod download
```

3. Run the application:
```bash
go run ./cmd/web/
```

4. Open your browser:
```
http://localhost:8080
```

## 🔧 Configuration

Edit `cmd/web/main.go` to configure:

- **Production Mode**: Set `app.InProduction = true` for production deployment
- **Session Lifetime**: Adjust `session.Lifetime` (default: 24 hours)
- **Port Number**: Change `portNumber` constant (default: :8080)

## 📚 Learning Objectives

This project demonstrates:

1. **Routing**: Chi router with multiple HTTP methods
2. **Middleware**: Custom and third-party middleware integration
3. **Sessions**: Stateful HTTP with session management
4. **CSRF Protection**: Security best practices
5. **Template Rendering**: Dynamic HTML generation with data passing
6. **Repository Pattern**: Clean architecture and dependency injection
7. **Configuration Management**: Centralized application settings

## 🔐 Security Features

- **CSRF Protection**: All POST requests protected with tokens
- **Secure Cookies**: HttpOnly and Secure flags in production
- **Session Management**: 24-hour lifetime with auto-renewal
- **Panic Recovery**: Graceful error handling with stack traces

## 🎯 API Endpoints

- `GET /` - Home page (stores remote IP in session)
- `GET /about` - About page (displays remote IP from session)

## 🚧 Development

### Running in Development Mode

```bash
# Development mode (app.InProduction = false)
go run ./cmd/web/
```

### Building for Production

```bash
# Set app.InProduction = true in main.go first
go build -o web-app ./cmd/web/
./web-app
```

## 📝 Notes

- Template cache is disabled in development for live editing
- CSRF tokens are generated for all forms
- Sessions persist across browser restarts
- Remote IP tracking demonstrates session usage

## 🙏 Acknowledgments

- Inspired by [Building Modern Web Applications with Go](https://www.udemy.com/course/building-modern-web-applications-with-go/)
- Built with GitHub Copilot assistance

## 📄 License

This is a learning project for educational purposes.


