# Java Refactor Playground Build Script for PowerShell
# Replaces Make functionality with Maven and PowerShell scripts

param(
    [Parameter(Position=0)]
    [string]$Command = "help"
)

# Colors for output
$Red = "Red"
$Green = "Green"
$Yellow = "Yellow"
$Blue = "Blue"

# Function to print colored output
function Write-Status {
    param([string]$Message)
    Write-Host "[INFO] $Message" -ForegroundColor $Blue
}

function Write-Success {
    param([string]$Message)
    Write-Host "[SUCCESS] $Message" -ForegroundColor $Green
}

function Write-Warning {
    param([string]$Message)
    Write-Host "[WARNING] $Message" -ForegroundColor $Yellow
}

function Write-Error {
    param([string]$Message)
    Write-Host "[ERROR] $Message" -ForegroundColor $Red
}

# Function to show help
function Show-Help {
    Write-Host "Java Refactor Playground - Build Script (PowerShell)" -ForegroundColor $Blue
    Write-Host "====================================================" -ForegroundColor $Blue
    Write-Host ""
    Write-Host "Available commands:"
    Write-Host "  help              - Show this help message"
    Write-Host "  install           - Install dependencies"
    Write-Host "  clean             - Clean build artifacts"
    Write-Host "  compile           - Compile the project"
    Write-Host "  test              - Run tests"
    Write-Host "  test-verbose      - Run tests with verbose output"
    Write-Host "  test-coverage     - Run tests with coverage report"
    Write-Host "  lint              - Run all linting tools"
    Write-Host "  format            - Format code (placeholder)"
    Write-Host "  analyze           - Run code quality analysis"
    Write-Host "  fix               - Run auto-fixer"
    Write-Host "  run               - Run the main application"
    Write-Host ""
    Write-Host "Benchmarking commands:"
    Write-Host "  benchmark-initial     - Record initial state"
    Write-Host "  benchmark-post-autofix - Record state after auto-fix"
    Write-Host "  benchmark-post-ai     - Record state after AI fixes"
    Write-Host "  benchmark-compare     - Compare all stages"
    Write-Host "  benchmark-report      - Generate benchmark report"
    Write-Host "  benchmark-full        - Run complete benchmark workflow"
    Write-Host ""
    Write-Host "Individual tools:"
    Write-Host "  checkstyle        - Run Checkstyle analysis"
    Write-Host "  spotbugs          - Run SpotBugs analysis"
    Write-Host "  pmd               - Run PMD analysis"
    Write-Host "  jacoco            - Generate coverage report"
    Write-Host ""
    Write-Host "Usage: .\build.ps1 <command>"
    Write-Host "Example: .\build.ps1 test"
}

# Function to check prerequisites
function Test-Prerequisites {
    Write-Status "Checking prerequisites..."
    
    # Check Java
    try {
        $javaVersion = java -version 2>&1 | Select-Object -First 1
        if ($LASTEXITCODE -ne 0) {
            throw "Java not found"
        }
    }
    catch {
        Write-Error "Java is not installed. Please install Java 11 or higher."
        exit 1
    }
    
    # Check Maven
    try {
        $mavenVersion = mvn -version 2>&1 | Select-Object -First 1
        if ($LASTEXITCODE -ne 0) {
            throw "Maven not found"
        }
    }
    catch {
        Write-Error "Maven is not installed. Please install Maven 3.6 or higher."
        exit 1
    }
    
    Write-Success "Prerequisites check passed"
}

# Function to install dependencies
function Install-Dependencies {
    Write-Status "Installing dependencies..."
    mvn clean install -DskipTests
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to install dependencies"
        exit 1
    }
    Write-Success "Dependencies installed successfully"
}

# Function to clean build artifacts
function Clear-Build {
    Write-Status "Cleaning build artifacts..."
    mvn clean
    if (Test-Path "target") { Remove-Item -Recurse -Force "target" }
    if (Test-Path "reports") { Remove-Item -Recurse -Force "reports" }
    Write-Success "Build artifacts cleaned"
}

# Function to compile the project
function Build-Project {
    Write-Status "Compiling project..."
    mvn compile
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to compile project"
        exit 1
    }
    Write-Success "Project compiled successfully"
}

# Function to run tests
function Test-Project {
    Write-Status "Running tests..."
    mvn test
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Some tests failed (this is expected for the exercise)"
    }
    Write-Success "Tests completed"
}

# Function to run tests with verbose output
function Test-ProjectVerbose {
    Write-Status "Running tests with verbose output..."
    mvn test -Ptest-verbose
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Some tests failed (this is expected for the exercise)"
    }
    Write-Success "Verbose tests completed"
}

# Function to run tests with coverage
function Test-ProjectCoverage {
    Write-Status "Running tests with coverage..."
    mvn test -Ptest-coverage
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "Some tests failed (this is expected for the exercise)"
    }
    Write-Success "Coverage report generated in target/site/jacoco/"
}

# Function to run all linting tools
function Invoke-Lint {
    Write-Status "Running linting tools..."
    Write-Status "1. Checkstyle..."
    mvn checkstyle:check
    Write-Status "2. SpotBugs..."
    mvn spotbugs:check
    Write-Status "3. PMD..."
    mvn pmd:check
    Write-Success "Linting completed"
}

# Function to format code
function Format-Code {
    Write-Status "Formatting code..."
    Write-Warning "Note: Install google-java-format for automatic formatting"
    Write-Warning "Manual formatting required for this exercise"
}

# Function to run code quality analysis
function Invoke-Analyze {
    Write-Status "Running code quality analysis..."
    mvn validate -Panalyze
    Write-Status "Running custom analysis tools..."
    Push-Location "tools"
    javac AnalyzeCodeQuality.java
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to compile AnalyzeCodeQuality"
        Pop-Location
        exit 1
    }
    java AnalyzeCodeQuality
    Pop-Location
    Write-Success "Analysis completed"
}

# Function to run auto-fixer
function Invoke-Fix {
    Write-Status "Running auto-fixer..."
    Push-Location "tools"
    javac AutoCodeFixerLibrariesOnly.java
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to compile AutoCodeFixerLibrariesOnly"
        Pop-Location
        exit 1
    }
    java AutoCodeFixerLibrariesOnly
    Pop-Location
    Write-Success "Auto-fixer completed"
}

# Function to run the main application
function Start-Application {
    Write-Status "Running main application..."
    mvn exec:java -Dexec.mainClass="com.library.Main"
    Write-Success "Application completed"
}

# Benchmarking functions
function Start-BenchmarkInitial {
    Write-Status "Recording initial benchmark..."
    Push-Location "tools"
    javac BenchmarkCodeQuality.java
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to compile BenchmarkCodeQuality"
        Pop-Location
        exit 1
    }
    java BenchmarkCodeQuality initial "Initial code quality state"
    Pop-Location
    Write-Success "Initial benchmark recorded"
}

function Start-BenchmarkPostAutofix {
    Write-Status "Recording post-autofix benchmark..."
    Push-Location "tools"
    java BenchmarkCodeQuality post-autofix "After running auto-fixer"
    Pop-Location
    Write-Success "Post-autofix benchmark recorded"
}

function Start-BenchmarkPostAI {
    Write-Status "Recording post-AI benchmark..."
    Push-Location "tools"
    java BenchmarkCodeQuality post-ai "After AI-assisted fixes"
    Pop-Location
    Write-Success "Post-AI benchmark recorded"
}

function Compare-Benchmarks {
    Write-Status "Comparing benchmark stages..."
    if (Test-Path "benchmark_results.json") {
        Write-Host "Benchmark results:"
        Get-Content "benchmark_results.json"
    } else {
        Write-Warning "No benchmark results found. Run benchmark-initial first."
    }
}

function Show-BenchmarkReport {
    Write-Status "Generating benchmark report..."
    if (Test-Path "benchmark_results.json") {
        Write-Host "=== BENCHMARK REPORT ==="
        Write-Host "Generated: $(Get-Date)"
        Write-Host ""
        Write-Host "Results:"
        Get-Content "benchmark_results.json"
    } else {
        Write-Warning "No benchmark results found."
    }
}

function Start-BenchmarkFull {
    Write-Status "Running complete benchmark workflow..."
    Write-Status "1. Recording initial state..."
    Start-BenchmarkInitial
    Write-Status "2. Running auto-fixer..."
    Invoke-Fix
    Write-Status "3. Recording post-autofix state..."
    Start-BenchmarkPostAutofix
    Write-Status "4. Generating report..."
    Show-BenchmarkReport
    Write-Success "Benchmark workflow completed!"
}

# Individual tool functions
function Invoke-Checkstyle {
    Write-Status "Running Checkstyle..."
    mvn checkstyle:check
    Write-Success "Checkstyle completed"
}

function Invoke-Spotbugs {
    Write-Status "Running SpotBugs..."
    mvn spotbugs:check
    Write-Success "SpotBugs completed"
}

function Invoke-PMD {
    Write-Status "Running PMD..."
    mvn pmd:check
    Write-Success "PMD completed"
}

function Invoke-JaCoCo {
    Write-Status "Running JaCoCo..."
    mvn test jacoco:report
    Write-Success "JaCoCo completed"
}

# Main script logic
function Main {
    # Check prerequisites
    Test-Prerequisites
    
    # Execute command
    switch ($Command.ToLower()) {
        "help" { Show-Help }
        "install" { Install-Dependencies }
        "clean" { Clear-Build }
        "compile" { Build-Project }
        "test" { Test-Project }
        "test-verbose" { Test-ProjectVerbose }
        "test-coverage" { Test-ProjectCoverage }
        "lint" { Invoke-Lint }
        "format" { Format-Code }
        "analyze" { Invoke-Analyze }
        "fix" { Invoke-Fix }
        "run" { Start-Application }
        "benchmark-initial" { Start-BenchmarkInitial }
        "benchmark-post-autofix" { Start-BenchmarkPostAutofix }
        "benchmark-post-ai" { Start-BenchmarkPostAI }
        "benchmark-compare" { Compare-Benchmarks }
        "benchmark-report" { Show-BenchmarkReport }
        "benchmark-full" { Start-BenchmarkFull }
        "checkstyle" { Invoke-Checkstyle }
        "spotbugs" { Invoke-Spotbugs }
        "pmd" { Invoke-PMD }
        "jacoco" { Invoke-JaCoCo }
        default {
            Write-Error "Unknown command: $Command"
            Write-Host ""
            Show-Help
            exit 1
        }
    }
}

# Run main function
Main
