#!/bin/bash

# Build and run the Bed & Breakfast booking application
# This script compiles the application and runs it if compilation succeeds

go build -o bookings ./cmd/web && ./bookings
