#!/bin/bash

# Java Refactor Playground Setup Script
# Replaces Make setup functionality

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

echo "Java Refactor Playground Setup"
echo "=============================="

# Check if Java is installed
if ! command -v java &> /dev/null; then
    print_error "Java is not installed. Please install Java 11 or higher."
    exit 1
fi

# Check Java version
JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 11 ]; then
    print_error "Java version $JAVA_VERSION is too old. Please install Java 11 or higher."
    exit 1
fi

print_success "Java version: $(java -version 2>&1 | head -n 1)"

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    print_error "Maven is not installed. Please install Maven 3.6 or higher."
    exit 1
fi

print_success "Maven version: $(mvn -version | head -n 1)"

# Create necessary directories
print_status "Creating directories..."
mkdir -p target/site
mkdir -p logs
mkdir -p reports

# Install dependencies
print_status "Installing dependencies..."
mvn clean install -DskipTests

if [ $? -eq 0 ]; then
    print_success "Dependencies installed successfully"
else
    print_error "Failed to install dependencies"
    exit 1
fi

# Compile the project
print_status "Compiling project..."
mvn compile

if [ $? -eq 0 ]; then
    print_success "Project compiled successfully"
else
    print_error "Failed to compile project"
    exit 1
fi

# Run tests
print_status "Running tests..."
mvn test

if [ $? -eq 0 ]; then
    print_success "Tests passed"
else
    print_warning "Some tests failed (this is expected for the exercise)"
fi

echo ""
print_success "Setup completed successfully!"
echo ""
echo "Next steps:"
echo "1. Run './build.sh help' to see available commands"
echo "2. Run './build.sh analyze' to start the code quality exercise"
echo "3. Follow the EXERCISE_SCRIPT.md for detailed instructions"
echo ""
echo "Happy coding! 🚀"
