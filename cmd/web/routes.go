package main

import (
	"bookings-udemy/pkg/config"
	"bookings-udemy/pkg/handlers"
	"net/http"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"
)

// routes sets up the application routes
func routes(app *config.AppConfig) http.Handler {
	// Create a new multiplexer (mux) using the chi router
	mux := chi.NewRouter()

	// Add middleware - Recoverer gracefully absorbs panics and prints the stack trace
	mux.Use(middleware.Recoverer)
	// Add NoSurf middleware for CSRF protection
	mux.Use(NoSurf)
	// Add SessionLoad middleware to load and save sessions
	mux.Use(SessionLoad)

	// Set up routes - GET requests
	// Home page route
	mux.Get("/", handlers.Repo.Home)

	// About page route
	mux.Get("/about", handlers.Repo.About)

	return mux
}
