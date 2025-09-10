# Java Refactor Playground Makefile
# Educational project for learning code quality tools

.PHONY: help install clean compile test test-verbose test-coverage lint format analyze fix benchmark-initial benchmark-post-autofix benchmark-post-ai benchmark-compare benchmark-report benchmark-full run

# Default target
help:
	@echo "Java Refactor Playground - Code Quality Exercise"
	@echo "================================================"
	@echo ""
	@echo "Available targets:"
	@echo "  help              - Show this help message"
	@echo "  install           - Install dependencies"
	@echo "  clean             - Clean build artifacts"
	@echo "  compile           - Compile the project"
	@echo "  test              - Run tests"
	@echo "  test-verbose      - Run tests with verbose output"
	@echo "  test-coverage     - Run tests with coverage report"
	@echo "  lint              - Run all linting tools"
	@echo "  format            - Format code"
	@echo "  analyze           - Run code quality analysis"
	@echo "  fix               - Run auto-fixer"
	@echo "  run               - Run the main application"
	@echo ""
	@echo "Benchmarking targets:"
	@echo "  benchmark-initial     - Record initial state"
	@echo "  benchmark-post-autofix - Record state after auto-fix"
	@echo "  benchmark-post-ai     - Record state after AI fixes"
	@echo "  benchmark-compare     - Compare all stages"
	@echo "  benchmark-report      - Generate benchmark report"
	@echo "  benchmark-full        - Run complete benchmark workflow"

# Install dependencies
install:
	@echo "Installing dependencies..."
	mvn clean install -DskipTests

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf target/
	@rm -rf reports/
	@echo "✅ Build artifacts cleaned"

# Compile the project
compile:
	@echo "Compiling project..."
	@mkdir -p target/classes
	@javac -d target/classes src/main/java/com/library/*.java
	@echo "✅ Project compiled successfully"

# Run tests
test:
	@echo "Running tests..."
	mvn test

# Run tests with verbose output
test-verbose:
	@echo "Running tests with verbose output..."
	mvn test -X

# Run tests with coverage
test-coverage:
	@echo "Running tests with coverage..."
	mvn test jacoco:report
	@echo "Coverage report generated in target/site/jacoco/"

# Run all linting tools
lint:
	@echo "Running linting tools..."
	@echo "1. Checkstyle..."
	mvn checkstyle:check
	@echo "2. SpotBugs..."
	mvn spotbugs:check
	@echo "3. PMD..."
	mvn pmd:check

# Format code (placeholder - would need google-java-format)
format:
	@echo "Formatting code..."
	@echo "Note: Install google-java-format for automatic formatting"
	@echo "Manual formatting required for this exercise"

# Run code quality analysis
analyze:
	@echo "Running code quality analysis..."
	cd tools && javac AnalyzeCodeQuality.java && java AnalyzeCodeQuality

# Run auto-fixer
fix:
	@echo "Running auto-fixer..."
	cd tools && javac AutoCodeFixerLibrariesOnly.java && java AutoCodeFixerLibrariesOnly

# Run the main application
run:
	@echo "Running main application..."
	@if [ -d "target/classes" ]; then \
		java -cp target/classes com.library.Main; \
	else \
		echo "Project not compiled. Run 'make compile' first."; \
	fi

# Benchmarking targets
benchmark-initial:
	@echo "Recording initial benchmark..."
	cd tools && javac BenchmarkCodeQuality.java && java BenchmarkCodeQuality initial "Initial code quality state"

benchmark-post-autofix:
	@echo "Recording post-autofix benchmark..."
	cd tools && java BenchmarkCodeQuality post-autofix "After running auto-fixer"

benchmark-post-ai:
	@echo "Recording post-AI benchmark..."
	cd tools && java BenchmarkCodeQuality post-ai "After AI-assisted fixes"

benchmark-compare:
	@echo "Comparing benchmark stages..."
	@if [ -f benchmark_results.json ]; then \
		echo "Benchmark results:"; \
		cat benchmark_results.json; \
	else \
		echo "No benchmark results found. Run benchmark-initial first."; \
	fi

benchmark-report:
	@echo "Generating benchmark report..."
	@if [ -f benchmark_results.json ]; then \
		echo "=== BENCHMARK REPORT ==="; \
		echo "Generated: $$(date)"; \
		echo ""; \
		echo "Results:"; \
		cat benchmark_results.json; \
	else \
		echo "No benchmark results found."; \
	fi

benchmark-full:
	@echo "Running complete benchmark workflow..."
	@echo "1. Recording initial state..."
	$(MAKE) benchmark-initial
	@echo "2. Running auto-fixer..."
	$(MAKE) fix
	@echo "3. Recording post-autofix state..."
	$(MAKE) benchmark-post-autofix
	@echo "4. Generating report..."
	$(MAKE) benchmark-report
	@echo "Benchmark workflow completed!"

# Individual tool targets
checkstyle:
	@echo "Running Checkstyle..."
	mvn checkstyle:check

spotbugs:
	@echo "Running SpotBugs..."
	mvn spotbugs:check

pmd:
	@echo "Running PMD..."
	mvn pmd:check

jacoco:
	@echo "Running JaCoCo..."
	mvn test jacoco:report

# Fix specific tools
fix-checkstyle:
	@echo "Fixing Checkstyle issues..."
	mvn checkstyle:check

fix-spotbugs:
	@echo "Fixing SpotBugs issues..."
	mvn spotbugs:check

fix-pmd:
	@echo "Fixing PMD issues..."
	mvn pmd:check
