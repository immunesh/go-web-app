package main

import (
	"net/http"
	"os"
	"testing"
)

// TestMain runs before all tests in the package
func TestMain(m *testing.M) {
	os.Exit(m.Run())
}

// myHandler implements http.Handler interface for testing
type myHandler struct{}

func (mh *myHandler) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	// Empty implementation - just satisfies the interface
}
