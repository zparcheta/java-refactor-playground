# Java Code Quality Exercise Script

This script provides step-by-step instructions for students to complete the code quality improvement exercise.

## Exercise Overview

Students will learn to:
1. Identify code quality issues using automated tools
2. Apply automated fixes using libraries
3. Compare before/after metrics
4. Use AI assistance for remaining issues

## Step-by-Step Instructions

### Phase 1: Initial Analysis

**Step 1**: Navigate to the project directory
```bash
cd java-refactor-playground
```

**Step 2**: Install dependencies
```bash
make install
```

**Step 3**: Run the application to see it works
```bash
make run
```

**Step 4**: Run initial code quality analysis
```bash
make analyze
```

**Step 5**: Review the generated report
```bash
cat code_quality_report_*.txt
```

**Step 6**: Record initial benchmark
```bash
make benchmark-initial
```

### Phase 2: Automated Fixes

**Step 7**: Run automated code fixes
```bash
make fix
```

**Step 8**: Run code quality analysis again
```bash
make analyze
```

**Step 9**: Compare the new report with the previous one
```bash
ls -la code_quality_report_*.txt
cat code_quality_report_*.txt | tail -20
```

**Step 10**: Record post-autofix benchmark
```bash
make benchmark-post-autofix
```

### Phase 3: Individual Tool Analysis

**Step 11**: Run Checkstyle analysis
```bash
make checkstyle
```

**Step 12**: Run SpotBugs analysis
```bash
make spotbugs
```

**Step 13**: Run PMD analysis
```bash
make pmd
```

**Step 14**: Run test coverage analysis
```bash
make test-coverage
```

### Phase 4: Manual and AI Fixes

**Step 15**: Review remaining issues in the latest report
```bash
cat code_quality_report_*.txt
```

**Step 16**: Use AI assistance to fix remaining issues
- Copy problematic code sections
- Ask AI to suggest improvements
- Implement the suggested fixes

**Step 17**: Run tests to ensure nothing is broken
```bash
make test
```

**Step 18**: Run final code quality analysis
```bash
make analyze
```

**Step 19**: Record post-AI benchmark
```bash
make benchmark-post-ai
```

### Phase 5: Comparison and Reporting

**Step 20**: Generate benchmark comparison
```bash
make benchmark-compare
```

**Step 21**: Generate final benchmark report
```bash
make benchmark-report
```

**Step 22**: Review the complete benchmark results
```bash
cat benchmark_results.json
```

## Expected Learning Outcomes

After completing this exercise, students should understand:

1. **Code Quality Tools**: How to use Checkstyle, SpotBugs, PMD, and JaCoCo
2. **Automated Fixes**: What can be fixed automatically vs manually
3. **Metrics Comparison**: How to measure and compare code quality improvements
4. **Professional Workflow**: Standard practices in Java development
5. **AI Assistance**: When and how to use AI for code improvement

## Common Issues and Solutions

### Issue: Maven command not found
**Solution**: Install Maven or use the system package manager

### Issue: Java version mismatch
**Solution**: Ensure Java 11+ is installed and JAVA_HOME is set

### Issue: Tests failing
**Solution**: Review test output and fix any compilation errors

### Issue: Tools not generating reports
**Solution**: Check that all dependencies are installed correctly

## Additional Exercises

### Advanced Exercise 1: Custom Rules
- Modify `checkstyle.xml` to add custom rules
- Run analysis and see how it affects the results

### Advanced Exercise 2: Performance Analysis
- Add performance profiling tools
- Identify and fix performance bottlenecks

### Advanced Exercise 3: Security Analysis
- Add security analysis tools
- Identify and fix security vulnerabilities

## Resources

- [Maven Documentation](https://maven.apache.org/guides/)
- [Checkstyle Documentation](https://checkstyle.sourceforge.io/)
- [SpotBugs Documentation](https://spotbugs.github.io/)
- [PMD Documentation](https://pmd.github.io/)
- [JaCoCo Documentation](https://www.jacoco.org/jacoco/)

## Assessment Criteria

Students will be assessed on:
1. **Tool Usage**: Correct use of code quality tools
2. **Issue Identification**: Ability to identify and categorize issues
3. **Fix Implementation**: Quality of implemented fixes
4. **Metrics Understanding**: Understanding of code quality metrics
5. **Documentation**: Quality of analysis and reporting
