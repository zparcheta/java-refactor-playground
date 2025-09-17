@echo off
REM Java Refactor Playground Build Script for Windows
REM Replaces Make functionality with Maven and batch scripts

setlocal enabledelayedexpansion

REM Function to show help
:show_help
echo Java Refactor Playground - Build Script (Windows)
echo ================================================
echo.
echo Available commands:
echo   help              - Show this help message
echo   install           - Install dependencies
echo   clean             - Clean build artifacts
echo   compile           - Compile the project
echo   test              - Run tests
echo   test-verbose      - Run tests with verbose output
echo   test-coverage     - Run tests with coverage report
echo   lint              - Run all linting tools
echo   format            - Format code (placeholder)
echo   analyze           - Run code quality analysis
echo   fix               - Run auto-fixer
echo   run               - Run the main application
echo.
echo Benchmarking commands:
echo   benchmark-initial     - Record initial state
echo   benchmark-post-autofix - Record state after auto-fix
echo   benchmark-post-ai     - Record state after AI fixes
echo   benchmark-compare     - Compare all stages
echo   benchmark-report      - Generate benchmark report
echo   benchmark-full        - Run complete benchmark workflow
echo.
echo Individual tools:
echo   checkstyle        - Run Checkstyle analysis
echo   spotbugs          - Run SpotBugs analysis
echo   pmd               - Run PMD analysis
echo   jacoco            - Generate coverage report
echo.
echo Usage: build.bat ^<command^>
echo Example: build.bat test
goto :eof

REM Function to check prerequisites
:check_prerequisites
echo [INFO] Checking prerequisites...

REM Check Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed. Please install Java 11 or higher.
    exit /b 1
)

REM Check Maven
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Maven is not installed. Please install Maven 3.6 or higher.
    exit /b 1
)

echo [SUCCESS] Prerequisites check passed
goto :eof

REM Function to install dependencies
:install_deps
echo [INFO] Installing dependencies...
mvn clean install -DskipTests
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies
    exit /b 1
)
echo [SUCCESS] Dependencies installed successfully
goto :eof

REM Function to clean build artifacts
:clean_build
echo [INFO] Cleaning build artifacts...
mvn clean
if exist target rmdir /s /q target
if exist reports rmdir /s /q reports
echo [SUCCESS] Build artifacts cleaned
goto :eof

REM Function to compile the project
:compile_project
echo [INFO] Compiling project...
mvn compile
if %errorlevel% neq 0 (
    echo [ERROR] Failed to compile project
    exit /b 1
)
echo [SUCCESS] Project compiled successfully
goto :eof

REM Function to run tests
:run_tests
echo [INFO] Running tests...
mvn test
if %errorlevel% neq 0 (
    echo [WARNING] Some tests failed (this is expected for the exercise)
)
echo [SUCCESS] Tests completed
goto :eof

REM Function to run tests with verbose output
:run_tests_verbose
echo [INFO] Running tests with verbose output...
mvn test -Ptest-verbose
if %errorlevel% neq 0 (
    echo [WARNING] Some tests failed (this is expected for the exercise)
)
echo [SUCCESS] Verbose tests completed
goto :eof

REM Function to run tests with coverage
:run_tests_coverage
echo [INFO] Running tests with coverage...
mvn test -Ptest-coverage
if %errorlevel% neq 0 (
    echo [WARNING] Some tests failed (this is expected for the exercise)
)
echo [SUCCESS] Coverage report generated in target/site/jacoco/
goto :eof

REM Function to run all linting tools
:run_lint
echo [INFO] Running linting tools...
echo [INFO] 1. Checkstyle...
mvn checkstyle:check
echo [INFO] 2. SpotBugs...
mvn spotbugs:check
echo [INFO] 3. PMD...
mvn pmd:check
echo [SUCCESS] Linting completed
goto :eof

REM Function to format code
:format_code
echo [INFO] Formatting code...
echo [WARNING] Note: Install google-java-format for automatic formatting
echo [WARNING] Manual formatting required for this exercise
goto :eof

REM Function to run code quality analysis
:run_analyze
echo [INFO] Running code quality analysis...
mvn validate -Panalyze
echo [INFO] Running custom analysis tools...
cd tools
javac AnalyzeCodeQuality.java
if %errorlevel% neq 0 (
    echo [ERROR] Failed to compile AnalyzeCodeQuality
    cd ..
    exit /b 1
)
java AnalyzeCodeQuality
cd ..
echo [SUCCESS] Analysis completed
goto :eof

REM Function to run auto-fixer
:run_fix
echo [INFO] Running auto-fixer...
cd tools
javac AutoCodeFixerLibrariesOnly.java
if %errorlevel% neq 0 (
    echo [ERROR] Failed to compile AutoCodeFixerLibrariesOnly
    cd ..
    exit /b 1
)
java AutoCodeFixerLibrariesOnly
cd ..
echo [SUCCESS] Auto-fixer completed
goto :eof

REM Function to run the main application
:run_app
echo [INFO] Running main application...
mvn exec:java -Dexec.mainClass="com.library.Main"
echo [SUCCESS] Application completed
goto :eof

REM Benchmarking functions
:benchmark_initial
echo [INFO] Recording initial benchmark...
cd tools
javac BenchmarkCodeQuality.java
if %errorlevel% neq 0 (
    echo [ERROR] Failed to compile BenchmarkCodeQuality
    cd ..
    exit /b 1
)
java BenchmarkCodeQuality initial "Initial code quality state"
cd ..
echo [SUCCESS] Initial benchmark recorded
goto :eof

:benchmark_post_autofix
echo [INFO] Recording post-autofix benchmark...
cd tools
java BenchmarkCodeQuality post-autofix "After running auto-fixer"
cd ..
echo [SUCCESS] Post-autofix benchmark recorded
goto :eof

:benchmark_post_ai
echo [INFO] Recording post-AI benchmark...
cd tools
java BenchmarkCodeQuality post-ai "After AI-assisted fixes"
cd ..
echo [SUCCESS] Post-AI benchmark recorded
goto :eof

:benchmark_compare
echo [INFO] Comparing benchmark stages...
if exist benchmark_results.json (
    echo Benchmark results:
    type benchmark_results.json
) else (
    echo [WARNING] No benchmark results found. Run benchmark-initial first.
)
goto :eof

:benchmark_report
echo [INFO] Generating benchmark report...
if exist benchmark_results.json (
    echo === BENCHMARK REPORT ===
    echo Generated: %date% %time%
    echo.
    echo Results:
    type benchmark_results.json
) else (
    echo [WARNING] No benchmark results found.
)
goto :eof

:benchmark_full
echo [INFO] Running complete benchmark workflow...
echo [INFO] 1. Recording initial state...
call :benchmark_initial
echo [INFO] 2. Running auto-fixer...
call :run_fix
echo [INFO] 3. Recording post-autofix state...
call :benchmark_post_autofix
echo [INFO] 4. Generating report...
call :benchmark_report
echo [SUCCESS] Benchmark workflow completed!
goto :eof

REM Individual tool functions
:run_checkstyle
echo [INFO] Running Checkstyle...
mvn checkstyle:check
echo [SUCCESS] Checkstyle completed
goto :eof

:run_spotbugs
echo [INFO] Running SpotBugs...
mvn spotbugs:check
echo [SUCCESS] SpotBugs completed
goto :eof

:run_pmd
echo [INFO] Running PMD...
mvn pmd:check
echo [SUCCESS] PMD completed
goto :eof

:run_jacoco
echo [INFO] Running JaCoCo...
mvn test jacoco:report
echo [SUCCESS] JaCoCo completed
goto :eof

REM Main script logic
:main
REM Check prerequisites
call :check_prerequisites

REM Parse command line arguments
set "command=%1"
if "%command%"=="" set "command=help"

if "%command%"=="help" (
    call :show_help
) else if "%command%"=="install" (
    call :install_deps
) else if "%command%"=="clean" (
    call :clean_build
) else if "%command%"=="compile" (
    call :compile_project
) else if "%command%"=="test" (
    call :run_tests
) else if "%command%"=="test-verbose" (
    call :run_tests_verbose
) else if "%command%"=="test-coverage" (
    call :run_tests_coverage
) else if "%command%"=="lint" (
    call :run_lint
) else if "%command%"=="format" (
    call :format_code
) else if "%command%"=="analyze" (
    call :run_analyze
) else if "%command%"=="fix" (
    call :run_fix
) else if "%command%"=="run" (
    call :run_app
) else if "%command%"=="benchmark-initial" (
    call :benchmark_initial
) else if "%command%"=="benchmark-post-autofix" (
    call :benchmark_post_autofix
) else if "%command%"=="benchmark-post-ai" (
    call :benchmark_post_ai
) else if "%command%"=="benchmark-compare" (
    call :benchmark_compare
) else if "%command%"=="benchmark-report" (
    call :benchmark_report
) else if "%command%"=="benchmark-full" (
    call :benchmark_full
) else if "%command%"=="checkstyle" (
    call :run_checkstyle
) else if "%command%"=="spotbugs" (
    call :run_spotbugs
) else if "%command%"=="pmd" (
    call :run_pmd
) else if "%command%"=="jacoco" (
    call :run_jacoco
) else (
    echo [ERROR] Unknown command: %command%
    echo.
    call :show_help
    exit /b 1
)

goto :eof

REM Run main function
call :main %*
