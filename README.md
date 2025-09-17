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
│   ├── AnalyzeCodeQuality.java    # Code quality analysis tool
│   ├── AutoCodeFixerLibrariesOnly.java # Auto-fixer using libraries
│   └── BenchmarkCodeQuality.java  # Benchmarking tool
├── scripts/
│   ├── compile.sh                 # Simple compilation script
│   ├── analyze_simple.sh          # Simple analysis script
│   └── setup.sh                   # Setup script
├── pom.xml                        # Maven configuration
├── checkstyle.xml                 # Checkstyle configuration
├── build.sh                       # Cross-platform build script (Linux/macOS)
├── build.bat                      # Cross-platform build script (Windows CMD)
├── build.ps1                      # Cross-platform build script (Windows PowerShell)
├── setup.sh                       # Setup script (Linux/macOS)
├── setup.bat                      # Setup script (Windows CMD)
└── setup.ps1                      # Setup script (Windows PowerShell)
```

## Features

- **Library Management System**: A simple library system with books, borrowing, and reviews
- **Intentional Code Issues**: Various code quality problems for educational purposes
- **Code Quality Tools**: Integration with Checkstyle, SpotBugs, PMD, and JaCoCo
- **Automated Analysis**: Tools to analyze and benchmark code quality
- **Educational Focus**: Designed for learning code quality best practices

## Quick Start

1. **Setup the project**:
   ```bash
   # Linux/macOS
   ./setup.sh
   
   # Windows (Command Prompt)
   setup.bat
   
   # Windows (PowerShell)
   .\setup.ps1
   ```

2. **Run the application**:
   ```bash
   # Linux/macOS
   ./build.sh run
   
   # Windows (Command Prompt)
   build.bat run
   
   # Windows (PowerShell)
   .\build.ps1 run
   ```

3. **Run tests**:
   ```bash
   # Linux/macOS
   ./build.sh test
   
   # Windows (Command Prompt)
   build.bat test
   
   # Windows (PowerShell)
   .\build.ps1 test
   ```

4. **Analyze code quality**:
   ```bash
   # Linux/macOS
   ./build.sh analyze
   
   # Windows (Command Prompt)
   build.bat analyze
   
   # Windows (PowerShell)
   .\build.ps1 analyze
   ```

## Available Commands

### Cross-Platform Build Scripts

The project now uses cross-platform build scripts instead of Make:

- **Linux/macOS**: `./build.sh <command>`
- **Windows (Command Prompt)**: `build.bat <command>`
- **Windows (PowerShell)**: `.\build.ps1 <command>`

### Basic Commands
- `help` - Show all available commands
- `install` - Install dependencies
- `clean` - Clean build artifacts
- `compile` - Compile the project
- `test` - Run tests
- `run` - Run the main application

### Code Quality Commands
- `lint` - Run all linting tools (Checkstyle, SpotBugs, PMD)
- `analyze` - Run comprehensive code quality analysis
- `fix` - Run automated code fixes
- `test-coverage` - Run tests with coverage report

### Individual Tools
- `checkstyle` - Run Checkstyle analysis
- `spotbugs` - Run SpotBugs analysis
- `pmd` - Run PMD analysis
- `jacoco` - Generate coverage report

### Benchmarking Commands
- `benchmark-initial` - Record initial code quality state
- `benchmark-post-autofix` - Record state after auto-fix
- `benchmark-post-ai` - Record state after AI fixes
- `benchmark-compare` - Compare all benchmark stages
- `benchmark-report` - Generate benchmark report
- `benchmark-full` - Run complete benchmark workflow

### Maven Commands (Alternative)

You can also use Maven directly:

```bash
# Basic Maven commands
mvn clean compile
mvn test
mvn exec:java -Dexec.mainClass="com.library.Main"

# With profiles
mvn test -Ptest-coverage
mvn validate -Panalyze
```

## Educational Exercise

This project is designed for a code quality improvement exercise:

1. **Initial Analysis**: Run `./build.sh analyze` to see current code quality issues
2. **Auto-Fix**: Run `./build.sh fix` to apply automated fixes
3. **Re-Analysis**: Run `./build.sh analyze` again to see improvements
4. **Manual Fixes**: Use AI or manual intervention for remaining issues
5. **Benchmarking**: Use `./build.sh benchmark-full` to track progress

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
- **Cross-Platform Scripts**: Bash, Batch, and PowerShell scripts for build automation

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
- Bash (Linux/macOS) or Command Prompt/PowerShell (Windows)

## Contributing

This is an educational project. Feel free to:
- Add more intentional code issues
- Improve the analysis tools
- Add more comprehensive tests
- Enhance the documentation

## License

This project is for educational purposes only.
