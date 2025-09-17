@echo off
REM Java Refactor Playground Setup Script for Windows
REM Replaces Make setup functionality

setlocal enabledelayedexpansion

echo Java Refactor Playground Setup
echo ==============================

REM Check if Java is installed
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed. Please install Java 11 or higher.
    exit /b 1
)

echo [SUCCESS] Java version:
java -version

REM Check if Maven is installed
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Maven is not installed. Please install Maven 3.6 or higher.
    exit /b 1
)

echo [SUCCESS] Maven version:
mvn -version

REM Create necessary directories
echo [INFO] Creating directories...
if not exist target mkdir target
if not exist target\site mkdir target\site
if not exist logs mkdir logs
if not exist reports mkdir reports

REM Install dependencies
echo [INFO] Installing dependencies...
mvn clean install -DskipTests

if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies
    exit /b 1
)
echo [SUCCESS] Dependencies installed successfully

REM Compile the project
echo [INFO] Compiling project...
mvn compile

if %errorlevel% neq 0 (
    echo [ERROR] Failed to compile project
    exit /b 1
)
echo [SUCCESS] Project compiled successfully

REM Run tests
echo [INFO] Running tests...
mvn test

if %errorlevel% neq 0 (
    echo [WARNING] Some tests failed (this is expected for the exercise)
) else (
    echo [SUCCESS] Tests passed
)

echo.
echo [SUCCESS] Setup completed successfully!
echo.
echo Next steps:
echo 1. Run 'build.bat help' to see available commands
echo 2. Run 'build.bat analyze' to start the code quality exercise
echo 3. Follow the EXERCISE_SCRIPT.md for detailed instructions
echo.
echo Happy coding! 🚀
