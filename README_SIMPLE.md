# Java Refactor Playground (Simple Version)

A Java project designed for educational purposes to teach code quality analysis and automated fixing. This version works without Maven and uses basic Java tools for analysis.

## Quick Start (No Maven Required)

1. **Compile the project**:
   ```bash
   make -f Makefile.simple compile
   ```

2. **Run the application**:
   ```bash
   make -f Makefile.simple run
   ```

3. **Analyze code quality**:
   ```bash
   make -f Makefile.simple analyze
   ```

4. **View fix suggestions**:
   ```bash
   make -f Makefile.simple fix
   ```

## Available Commands (Simple Version)

- `make -f Makefile.simple help` - Show all available commands
- `make -f Makefile.simple clean` - Clean build artifacts
- `make -f Makefile.simple compile` - Compile the project
- `make -f Makefile.simple run` - Run the main application
- `make -f Makefile.simple analyze` - Run code quality analysis
- `make -f Makefile.simple fix` - Show fix suggestions
- `make -f Makefile.simple benchmark` - Run benchmark analysis
- `make -f Makefile.simple setup` - Setup the project

## Educational Exercise (Simple Version)

1. **Initial Analysis**: Run `make -f Makefile.simple analyze`
2. **Review Issues**: Check the generated `reports/code_quality_report_*.txt` file
3. **Apply Fixes**: Use the suggestions to fix code quality issues
4. **Re-Analysis**: Run analysis again to see improvements
5. **Compare Results**: Use `make -f Makefile.simple benchmark` to compare

## Code Quality Issues Detected

The simple analysis tool detects:

### Style Issues (15 found)
- Boolean comparisons with `== true/false`
- Null comparisons with `== null/!= null`

### Logic Issues (14 found)
- Traditional for loops that could use enhanced for loops
- Inefficient boolean checks

### Performance Issues (7 found)
- String concatenation in loops
- Inefficient data structure usage

## Example Fixes

### Before (Issues):
```java
if (book.getIsAvailable() == true) {
    // ...
}

if (book == null) {
    // ...
}

for (int i = 0; i < books.size(); i++) {
    Book book = books.get(i);
    // ...
}
```

### After (Fixed):
```java
if (book.getIsAvailable()) {
    // ...
}

if (book == null) {
    // ...
}

for (Book book : books) {
    // ...
}
```

## Project Structure

```
java-refactor-playground/
├── src/main/java/com/library/
│   ├── Book.java              # Book entity with intentional issues
│   ├── LibraryManager.java    # Library management logic
│   └── Main.java              # Main application entry point
├── src/test/java/com/library/
│   ├── BookTest.java          # Unit tests for Book class
│   └── LibraryManagerTest.java # Unit tests for LibraryManager
├── scripts/
│   ├── compile.sh             # Simple compilation script
│   ├── analyze_simple.sh      # Simple analysis script
│   └── setup.sh               # Setup script
├── reports/                   # Generated analysis reports
├── Makefile.simple            # Simple Makefile (no Maven)
└── README_SIMPLE.md           # This file
```

## Requirements

- Java 11 or higher
- Make (optional, for convenience commands)
- Basic command line tools (grep, find, etc.)

## Learning Objectives

After completing this exercise, students will:

- Understand common Java code quality issues
- Learn to identify style, logic, and performance problems
- Practice manual code fixing techniques
- Compare before/after code quality metrics
- Develop skills in code refactoring

## Advanced Version

For a more comprehensive analysis with professional tools, install Maven and use the full version:

```bash
# Install Maven first, then:
make install
make analyze
make fix
```

The full version includes:
- Checkstyle for style analysis
- SpotBugs for bug detection
- PMD for code quality analysis
- JaCoCo for coverage analysis

## Troubleshooting

### Issue: Java not found
**Solution**: Install Java 11+ and ensure it's in your PATH

### Issue: Make not found
**Solution**: Use the scripts directly:
```bash
./scripts/compile.sh
./scripts/analyze_simple.sh
```

### Issue: Permission denied
**Solution**: Make scripts executable:
```bash
chmod +x scripts/*.sh
```

## Contributing

This is an educational project. Feel free to:
- Add more intentional code issues
- Improve the analysis scripts
- Add more comprehensive tests
- Enhance the documentation
