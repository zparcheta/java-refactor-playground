# Java Refactor Playground

A Java project designed for educational purposes to teach code quality analysis, automated fixing, and benchmarking tools. This project contains intentional code quality issues that students can learn to identify and fix using various Java development tools.

## Project Structure

```
java-refactor-playground/
├── src/
│   ├── main/java/com/library/
│   │   ├── Book.java              # Book entity with intentional issues
│   │   ├── LibraryManager.java    # Library management logic
│   │   └── Main.java              # Main application entry point
│   └── test/java/com/library/
│       ├── BookTest.java          # Unit tests for Book class
│       └── LibraryManagerTest.java # Unit tests for LibraryManager
├── tools/
│   ├── analyze_code_quality.java  # Code quality analysis tool
│   ├── auto_code_fixer_libraries_only.java # Auto-fixer using libraries
│   └── benchmark_code_quality.java # Benchmarking tool
├── pom.xml                        # Maven configuration
├── checkstyle.xml                 # Checkstyle configuration
└── Makefile                       # Build automation
```

## Features

- **Library Management System**: A simple library system with books, borrowing, and reviews
- **Intentional Code Issues**: Various code quality problems for educational purposes
- **Code Quality Tools**: Integration with Checkstyle, SpotBugs, PMD, and JaCoCo
- **Automated Analysis**: Tools to analyze and benchmark code quality
- **Educational Focus**: Designed for learning code quality best practices

## Quick Start

1. **Install dependencies**:
   ```bash
   make install
   ```

2. **Run the application**:
   ```bash
   make run
   ```

3. **Run tests**:
   ```bash
   make test
   ```

4. **Analyze code quality**:
   ```bash
   make analyze
   ```

## Available Commands

### Basic Commands
- `make help` - Show all available commands
- `make install` - Install dependencies
- `make clean` - Clean build artifacts
- `make compile` - Compile the project
- `make test` - Run tests
- `make run` - Run the main application

### Code Quality Commands
- `make lint` - Run all linting tools (Checkstyle, SpotBugs, PMD)
- `make analyze` - Run comprehensive code quality analysis
- `make fix` - Run automated code fixes
- `make test-coverage` - Run tests with coverage report

### Individual Tools
- `make checkstyle` - Run Checkstyle analysis
- `make spotbugs` - Run SpotBugs analysis
- `make pmd` - Run PMD analysis
- `make jacoco` - Generate coverage report

### Benchmarking Commands
- `make benchmark-initial` - Record initial code quality state
- `make benchmark-post-autofix` - Record state after auto-fix
- `make benchmark-post-ai` - Record state after AI fixes
- `make benchmark-compare` - Compare all benchmark stages
- `make benchmark-full` - Run complete benchmark workflow

## Educational Exercise

This project is designed for a code quality improvement exercise:

1. **Initial Analysis**: Run `make analyze` to see current code quality issues
2. **Auto-Fix**: Run `make fix` to apply automated fixes
3. **Re-Analysis**: Run `make analyze` again to see improvements
4. **Manual Fixes**: Use AI or manual intervention for remaining issues
5. **Benchmarking**: Use `make benchmark-full` to track progress

## Code Quality Issues

The project contains various intentional issues:

- **Style Issues**: Inconsistent formatting, naming conventions
- **Code Smells**: Long methods, duplicate code, magic numbers
- **Performance Issues**: Inefficient algorithms, unnecessary object creation
- **Security Issues**: Potential vulnerabilities (for educational purposes)
- **Test Issues**: Missing tests, incomplete test coverage

## Tools Used

- **Maven**: Build automation and dependency management
- **JUnit 5**: Unit testing framework
- **Checkstyle**: Code style and formatting analysis
- **SpotBugs**: Static analysis for bug detection
- **PMD**: Code quality analysis and rule enforcement
- **JaCoCo**: Code coverage analysis
- **Make**: Build automation and task runner

## Learning Objectives

After completing this exercise, students will:

- Understand common Java code quality issues
- Learn to use professional code quality tools
- Practice automated vs manual code fixing
- Compare before/after code quality metrics
- Develop skills in code refactoring and improvement

## Requirements

- Java 11 or higher
- Maven 3.6 or higher
- Make (optional, for convenience commands)

## Contributing

This is an educational project. Feel free to:
- Add more intentional code issues
- Improve the analysis tools
- Add more comprehensive tests
- Enhance the documentation

## License

This project is for educational purposes only.
