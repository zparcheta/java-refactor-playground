#!/bin/bash

# Simple compilation script for Java Refactor Playground
# This script compiles the project without Maven

echo "Compiling Java Refactor Playground..."
echo "===================================="

# Create output directory
mkdir -p target/classes
mkdir -p target/test-classes

# Compile main source files
echo "Compiling main source files..."
javac -d target/classes src/main/java/com/library/*.java

if [ $? -eq 0 ]; then
    echo "✅ Main source files compiled successfully"
else
    echo "❌ Failed to compile main source files"
    exit 1
fi

# Compile test files (with JUnit on classpath if available)
echo "Compiling test files..."
if [ -f "lib/junit-platform-console-standalone.jar" ]; then
    javac -cp "target/classes:lib/junit-platform-console-standalone.jar" -d target/test-classes src/test/java/com/library/*.java
else
    echo "⚠️  JUnit not found, skipping test compilation"
    echo "   Download JUnit 5 and place it in lib/ directory"
fi

echo "✅ Compilation completed!"
echo ""
echo "To run the application:"
echo "  java -cp target/classes com.library.Main"
echo ""
echo "To run tests (if JUnit is available):"
echo "  java -cp target/classes:target/test-classes:lib/junit-platform-console-standalone.jar org.junit.platform.console.ConsoleLauncher --scan-classpath"
