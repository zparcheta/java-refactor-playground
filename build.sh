#!/bin/bash

# Java Refactor Playground Build Script
# Replaces Make functionality with Maven and shell scripts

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

# Function to show help
show_help() {
    echo "Java Refactor Playground - Build Script"
    echo "======================================="
    echo ""
    echo "Available commands:"
    echo "  help              - Show this help message"
    echo "  install           - Install dependencies"
    echo "  clean             - Clean build artifacts"
    echo "  compile           - Compile the project"
    echo "  test              - Run tests"
    echo "  test-verbose      - Run tests with verbose output"
    echo "  test-coverage     - Run tests with coverage report"
    echo "  lint              - Run all linting tools"
    echo "  format            - Format code (placeholder)"
    echo "  analyze           - Run code quality analysis"
    echo "  fix               - Run auto-fixer"
    echo "  run               - Run the main application"
    echo ""
    echo "Benchmarking commands:"
    echo "  benchmark-initial     - Record initial state"
    echo "  benchmark-post-autofix - Record state after auto-fix"
    echo "  benchmark-post-ai     - Record state after AI fixes"
    echo "  benchmark-compare     - Compare all stages"
    echo "  benchmark-report      - Generate benchmark report"
    echo "  benchmark-full        - Run complete benchmark workflow"
    echo ""
    echo "Individual tools:"
    echo "  checkstyle        - Run Checkstyle analysis"
    echo "  spotbugs          - Run SpotBugs analysis"
    echo "  pmd               - Run PMD analysis"
    echo "  jacoco            - Generate coverage report"
    echo ""
    echo "Usage: ./build.sh <command>"
    echo "Example: ./build.sh test"
}

# Function to check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."
    
    # Check Java
    if ! command -v java &> /dev/null; then
        print_error "Java is not installed. Please install Java 11 or higher."
        exit 1
    fi
    
    # Check Maven
    if ! command -v mvn &> /dev/null; then
        print_error "Maven is not installed. Please install Maven 3.6 or higher."
        exit 1
    fi
    
    print_success "Prerequisites check passed"
}

# Function to install dependencies
install_deps() {
    print_status "Installing dependencies..."
    mvn clean install -DskipTests
    print_success "Dependencies installed successfully"
}

# Function to clean build artifacts
clean_build() {
    print_status "Cleaning build artifacts..."
    mvn clean
    rm -rf target/
    rm -rf reports/
    print_success "Build artifacts cleaned"
}

# Function to compile the project
compile_project() {
    print_status "Compiling project..."
    mvn compile
    print_success "Project compiled successfully"
}

# Function to run tests
run_tests() {
    print_status "Running tests..."
    mvn test
    print_success "Tests completed"
}

# Function to run tests with verbose output
run_tests_verbose() {
    print_status "Running tests with verbose output..."
    mvn test -Ptest-verbose
    print_success "Verbose tests completed"
}

# Function to run tests with coverage
run_tests_coverage() {
    print_status "Running tests with coverage..."
    mvn test -Ptest-coverage
    print_success "Coverage report generated in target/site/jacoco/"
}

# Function to run all linting tools
run_lint() {
    print_status "Running linting tools..."
    print_status "1. Checkstyle..."
    mvn checkstyle:check
    print_status "2. SpotBugs..."
    mvn spotbugs:check
    print_status "3. PMD..."
    mvn pmd:check
    print_success "Linting completed"
}

# Function to format code
format_code() {
    print_status "Formatting code..."
    print_warning "Note: Install google-java-format for automatic formatting"
    print_warning "Manual formatting required for this exercise"
}

# Function to run code quality analysis
run_analyze() {
    print_status "Running code quality analysis..."
    mvn validate -Panalyze
    print_status "Running custom analysis tools..."
    cd tools && javac AnalyzeCodeQuality.java && java AnalyzeCodeQuality
    cd ..
    print_success "Analysis completed"
}

# Function to run auto-fixer
run_fix() {
    print_status "Running auto-fixer..."
    cd tools && javac AutoCodeFixerLibrariesOnly.java && java AutoCodeFixerLibrariesOnly
    cd ..
    print_success "Auto-fixer completed"
}

# Function to run the main application
run_app() {
    print_status "Running main application..."
    mvn exec:java -Dexec.mainClass="com.library.Main"
    print_success "Application completed"
}

# Benchmarking functions
benchmark_initial() {
    print_status "Recording initial benchmark..."
    cd tools && javac BenchmarkCodeQuality.java && java BenchmarkCodeQuality initial "Initial code quality state"
    cd ..
    print_success "Initial benchmark recorded"
}

benchmark_post_autofix() {
    print_status "Recording post-autofix benchmark..."
    cd tools && java BenchmarkCodeQuality post-autofix "After running auto-fixer"
    cd ..
    print_success "Post-autofix benchmark recorded"
}

benchmark_post_ai() {
    print_status "Recording post-AI benchmark..."
    cd tools && java BenchmarkCodeQuality post-ai "After AI-assisted fixes"
    cd ..
    print_success "Post-AI benchmark recorded"
}

benchmark_compare() {
    print_status "Comparing benchmark stages..."
    if [ -f benchmark_results.json ]; then
        echo "Benchmark results:"
        cat benchmark_results.json
    else
        print_warning "No benchmark results found. Run benchmark-initial first."
    fi
}

benchmark_report() {
    print_status "Generating benchmark report..."
    if [ -f benchmark_results.json ]; then
        echo "=== BENCHMARK REPORT ==="
        echo "Generated: $(date)"
        echo ""
        echo "Results:"
        cat benchmark_results.json
    else
        print_warning "No benchmark results found."
    fi
}

benchmark_full() {
    print_status "Running complete benchmark workflow..."
    print_status "1. Recording initial state..."
    benchmark_initial
    print_status "2. Running auto-fixer..."
    run_fix
    print_status "3. Recording post-autofix state..."
    benchmark_post_autofix
    print_status "4. Generating report..."
    benchmark_report
    print_success "Benchmark workflow completed!"
}

# Individual tool functions
run_checkstyle() {
    print_status "Running Checkstyle..."
    mvn checkstyle:check
    print_success "Checkstyle completed"
}

run_spotbugs() {
    print_status "Running SpotBugs..."
    mvn spotbugs:check
    print_success "SpotBugs completed"
}

run_pmd() {
    print_status "Running PMD..."
    mvn pmd:check
    print_success "PMD completed"
}

run_jacoco() {
    print_status "Running JaCoCo..."
    mvn test jacoco:report
    print_success "JaCoCo completed"
}

# Main script logic
main() {
    # Check prerequisites
    check_prerequisites
    
    # Parse command line arguments
    case "${1:-help}" in
        "help")
            show_help
            ;;
        "install")
            install_deps
            ;;
        "clean")
            clean_build
            ;;
        "compile")
            compile_project
            ;;
        "test")
            run_tests
            ;;
        "test-verbose")
            run_tests_verbose
            ;;
        "test-coverage")
            run_tests_coverage
            ;;
        "lint")
            run_lint
            ;;
        "format")
            format_code
            ;;
        "analyze")
            run_analyze
            ;;
        "fix")
            run_fix
            ;;
        "run")
            run_app
            ;;
        "benchmark-initial")
            benchmark_initial
            ;;
        "benchmark-post-autofix")
            benchmark_post_autofix
            ;;
        "benchmark-post-ai")
            benchmark_post_ai
            ;;
        "benchmark-compare")
            benchmark_compare
            ;;
        "benchmark-report")
            benchmark_report
            ;;
        "benchmark-full")
            benchmark_full
            ;;
        "checkstyle")
            run_checkstyle
            ;;
        "spotbugs")
            run_spotbugs
            ;;
        "pmd")
            run_pmd
            ;;
        "jacoco")
            run_jacoco
            ;;
        *)
            print_error "Unknown command: $1"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"
