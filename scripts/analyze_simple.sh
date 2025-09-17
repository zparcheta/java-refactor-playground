#!/bin/bash

# Simple Code Quality Analysis Script
# This script analyzes code quality without Maven

echo "Java Code Quality Analysis (Simple Version)"
echo "==========================================="

# Create reports directory
mkdir -p reports
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT_FILE="reports/code_quality_report_${TIMESTAMP}.txt"

echo "Report: $REPORT_FILE"
echo ""

# Start report
{
    echo "CODE QUALITY ANALYSIS REPORT"
    echo "============================"
    echo "Generated: $(date)"
    echo "Project: $(pwd)"
    echo ""
} > "$REPORT_FILE"

# Check compilation
echo "1. Checking compilation..."
{
    echo "COMPILATION CHECK"
    echo "=================="
    echo "Command: javac -d target/classes src/main/java/com/library/*.java"
    echo ""
} >> "$REPORT_FILE"

if javac -d target/classes src/main/java/com/library/*.java 2>&1 | tee -a "$REPORT_FILE"; then
    echo "✅ Compilation successful"
    {
        echo "Result: SUCCESS"
        echo ""
    } >> "$REPORT_FILE"
else
    echo "❌ Compilation failed"
    {
        echo "Result: FAILED"
        echo ""
    } >> "$REPORT_FILE"
fi

# Check for common code quality issues
echo "2. Analyzing code quality issues..."

# Count potential issues
STYLE_ISSUES=0
LOGIC_ISSUES=0
PERFORMANCE_ISSUES=0

# Check for style issues
STYLE_ISSUES=$((STYLE_ISSUES + $(grep -r "== true" src/ | wc -l)))
STYLE_ISSUES=$((STYLE_ISSUES + $(grep -r "== false" src/ | wc -l)))
STYLE_ISSUES=$((STYLE_ISSUES + $(grep -r "== null" src/ | wc -l)))
STYLE_ISSUES=$((STYLE_ISSUES + $(grep -r "!= null" src/ | wc -l)))

# Check for logic issues
LOGIC_ISSUES=$((LOGIC_ISSUES + $(grep -r "for (int i = 0; i <" src/ | wc -l)))
LOGIC_ISSUES=$((LOGIC_ISSUES + $(grep -r "if (.*== true)" src/ | wc -l)))

# Check for performance issues
PERFORMANCE_ISSUES=$((PERFORMANCE_ISSUES + $(grep -r "new ArrayList" src/ | wc -l)))
PERFORMANCE_ISSUES=$((PERFORMANCE_ISSUES + $(grep -r "String.*=.*+" src/ | wc -l)))

{
    echo "CODE QUALITY ANALYSIS"
    echo "====================="
    echo "Style Issues Found: $STYLE_ISSUES"
    echo "Logic Issues Found: $LOGIC_ISSUES"
    echo "Performance Issues Found: $PERFORMANCE_ISSUES"
    echo "Total Issues: $((STYLE_ISSUES + LOGIC_ISSUES + PERFORMANCE_ISSUES))"
    echo ""
} >> "$REPORT_FILE"

# Generate detailed analysis
{
    echo "DETAILED ANALYSIS"
    echo "================="
    echo ""
    
    echo "Style Issues:"
    echo "- Boolean comparisons with == true/false: $(grep -r "== true\|== false" src/ | wc -l)"
    echo "- Null comparisons with == null: $(grep -r "== null\|!= null" src/ | wc -l)"
    echo ""
    
    echo "Logic Issues:"
    echo "- Traditional for loops: $(grep -r "for (int i = 0; i <" src/ | wc -l)"
    echo "- Inefficient boolean checks: $(grep -r "if (.*== true)" src/ | wc -l)"
    echo ""
    
    echo "Performance Issues:"
    echo "- String concatenation in loops: $(grep -r "String.*=.*+" src/ | wc -l)"
    echo "- ArrayList usage: $(grep -r "new ArrayList" src/ | wc -l)"
    echo ""
} >> "$REPORT_FILE"


echo "✅ Analysis completed!"
echo "📊 Total issues found: $((STYLE_ISSUES + LOGIC_ISSUES + PERFORMANCE_ISSUES))"
echo "📄 Report saved: $REPORT_FILE"
echo ""
echo "Next steps:"
echo "1. Review the report: cat $REPORT_FILE"
echo "2. Apply suggested fixes based on the analysis"
echo "3. Run './build.sh analyze' again to see improvements"
