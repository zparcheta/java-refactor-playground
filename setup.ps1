# Java Refactor Playground Setup Script for PowerShell
# Replaces Make setup functionality

Write-Host "Java Refactor Playground Setup" -ForegroundColor Blue
Write-Host "==============================" -ForegroundColor Blue

# Check if Java is installed
try {
    $javaVersion = java -version 2>&1 | Select-Object -First 1
    if ($LASTEXITCODE -ne 0) {
        throw "Java not found"
    }
    Write-Host "[SUCCESS] Java version: $javaVersion" -ForegroundColor Green
}
catch {
    Write-Host "[ERROR] Java is not installed. Please install Java 11 or higher." -ForegroundColor Red
    exit 1
}

# Check if Maven is installed
try {
    $mavenVersion = mvn -version 2>&1 | Select-Object -First 1
    if ($LASTEXITCODE -ne 0) {
        throw "Maven not found"
    }
    Write-Host "[SUCCESS] Maven version: $mavenVersion" -ForegroundColor Green
}
catch {
    Write-Host "[ERROR] Maven is not installed. Please install Maven 3.6 or higher." -ForegroundColor Red
    exit 1
}

# Create necessary directories
Write-Host "[INFO] Creating directories..." -ForegroundColor Blue
if (!(Test-Path "target")) { New-Item -ItemType Directory -Path "target" }
if (!(Test-Path "target/site")) { New-Item -ItemType Directory -Path "target/site" }
if (!(Test-Path "logs")) { New-Item -ItemType Directory -Path "logs" }
if (!(Test-Path "reports")) { New-Item -ItemType Directory -Path "reports" }

# Install dependencies
Write-Host "[INFO] Installing dependencies..." -ForegroundColor Blue
mvn clean install -DskipTests

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to install dependencies" -ForegroundColor Red
    exit 1
}
Write-Host "[SUCCESS] Dependencies installed successfully" -ForegroundColor Green

# Compile the project
Write-Host "[INFO] Compiling project..." -ForegroundColor Blue
mvn compile

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Failed to compile project" -ForegroundColor Red
    exit 1
}
Write-Host "[SUCCESS] Project compiled successfully" -ForegroundColor Green

# Run tests
Write-Host "[INFO] Running tests..." -ForegroundColor Blue
mvn test

if ($LASTEXITCODE -ne 0) {
    Write-Host "[WARNING] Some tests failed (this is expected for the exercise)" -ForegroundColor Yellow
} else {
    Write-Host "[SUCCESS] Tests passed" -ForegroundColor Green
}

Write-Host ""
Write-Host "[SUCCESS] Setup completed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Blue
Write-Host "1. Run '.\build.ps1 help' to see available commands" -ForegroundColor Blue
Write-Host "2. Run '.\build.ps1 analyze' to start the code quality exercise" -ForegroundColor Blue
Write-Host "3. Follow the EXERCISE_SCRIPT.md for detailed instructions" -ForegroundColor Blue
Write-Host ""
Write-Host "Happy coding! 🚀" -ForegroundColor Green
