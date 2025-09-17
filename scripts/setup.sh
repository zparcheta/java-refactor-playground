#!/bin/bash

# Java Refactor Playground Setup Script
# This script sets up the development environment

echo "Java Refactor Playground Setup"
echo "=============================="

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "❌ Java is not installed. Please install Java 11 or higher."
    exit 1
fi

# Check Java version
JAVA_VERSION=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2 | cut -d'.' -f1)
if [ "$JAVA_VERSION" -lt 11 ]; then
    echo "❌ Java version $JAVA_VERSION is too old. Please install Java 11 or higher."
    exit 1
fi

echo "✅ Java version: $(java -version 2>&1 | head -n 1)"

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven is not installed. Please install Maven 3.6 or higher."
    exit 1
fi

echo "✅ Maven version: $(mvn -version | head -n 1)"

# Check if Make is installed
if ! command -v make &> /dev/null; then
    echo "⚠️  Make is not installed. You can still use Maven commands directly."
else
    echo "✅ Make is available"
fi

# Create necessary directories
echo "📁 Creating directories..."
mkdir -p target/site
mkdir -p logs

# Install dependencies
echo "📦 Installing dependencies..."
mvn clean install -DskipTests

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Compile the project
echo "🔨 Compiling project..."
mvn compile

if [ $? -eq 0 ]; then
    echo "✅ Project compiled successfully"
else
    echo "❌ Failed to compile project"
    exit 1
fi

# Run tests
echo "🧪 Running tests..."
mvn test

if [ $? -eq 0 ]; then
    echo "✅ Tests passed"
else
    echo "⚠️  Some tests failed (this is expected for the exercise)"
fi

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "Next steps:"
echo "1. Run './build.sh help' to see available commands"
echo "2. Run './build.sh analyze' to start the code quality exercise"
echo "3. Follow the EXERCISE_SCRIPT.md for detailed instructions"
echo ""
echo "Happy coding! 🚀"
