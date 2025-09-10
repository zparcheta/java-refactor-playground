import java.io.*;
import java.nio.file.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.regex.Pattern;

public class AnalyzeCodeQuality {
    private String projectDir;
    private String reportFile;
    
    public AnalyzeCodeQuality() {
        // Get the parent directory (project root) since we run from tools/
        String currentDir = System.getProperty("user.dir");
        if (currentDir.endsWith("/tools")) {
            this.projectDir = currentDir.substring(0, currentDir.length() - 6);
        } else {
            this.projectDir = currentDir;
        }
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss"));
        this.reportFile = this.projectDir + "/code_quality_report_" + timestamp + ".txt";
    }
    
    public static void main(String[] args) {
        AnalyzeCodeQuality analyzer = new AnalyzeCodeQuality();
        analyzer.runFullAnalysis();
    }
    
    public void runFullAnalysis() {
        System.out.println("CODE QUALITY ANALYSIS");
        System.out.println("Report: " + reportFile);
        System.out.println();
        
        StringBuilder report = new StringBuilder();
        report.append("CODE QUALITY ANALYSIS REPORT\n");
        report.append("=".repeat(50)).append("\n");
        report.append("Generated: ").append(LocalDateTime.now()).append("\n");
        report.append("Project: ").append(projectDir).append("\n\n");
        
        // Run code quality analysis (without Maven)
        runCompilationCheck(report);
        runCodeQualityAnalysis(report);
        
        // Save report
        saveReport(report.toString());
        
        System.out.println("\nREPORT SAVED: " + reportFile);
    }
    
    private void runCompilationCheck(StringBuilder report) {
        System.out.println("Running compilation check...");
        report.append("COMPILATION CHECK\n");
        report.append("-".repeat(20)).append("\n");
        
        try {
            // Create target/classes directory first
            new File(projectDir + "/target/classes").mkdirs();
            
            ProcessBuilder pb = new ProcessBuilder("javac", "-d", "target/classes", 
                "src/main/java/com/library/Book.java",
                "src/main/java/com/library/LibraryManager.java", 
                "src/main/java/com/library/Main.java");
            pb.directory(new File(projectDir));
            Process process = pb.start();
            
            String output = readProcessOutput(process);
            int exitCode = process.waitFor();
            
            report.append("Exit code: ").append(exitCode).append("\n");
            if (output.length() > 0) {
                report.append("Output:\n").append(output).append("\n");
            }
            
            if (exitCode == 0) {
                System.out.println("✓ Compilation successful");
                report.append("Result: SUCCESS\n");
            } else {
                System.out.println("✗ Compilation failed");
                report.append("Result: FAILED\n");
            }
        } catch (Exception e) {
            report.append("ERROR: ").append(e.getMessage()).append("\n");
            System.out.println("✗ Compilation failed: " + e.getMessage());
        }
        report.append("\n");
    }
    
    private void runCodeQualityAnalysis(StringBuilder report) {
        System.out.println("Running code quality analysis...");
        report.append("CODE QUALITY ANALYSIS\n");
        report.append("-".repeat(20)).append("\n");
        
        try {
            // Count potential issues
            int styleIssues = 0;
            int logicIssues = 0;
            int performanceIssues = 0;
            int codeSmellIssues = 0;
            
            // Check for style issues
            styleIssues += countOccurrences("== true", "src/");
            styleIssues += countOccurrences("== false", "src/");
            styleIssues += countOccurrences("== null", "src/");
            styleIssues += countOccurrences("!= null", "src/");
            styleIssues += countOccurrences("!= true", "src/");
            styleIssues += countOccurrences("!= false", "src/");
            
            // Check for logic issues
            logicIssues += countOccurrences("for (int i = 0; i <", "src/");
            logicIssues += countOccurrences("if (.*== true)", "src/");
            logicIssues += countOccurrences("if (.*== false)", "src/");
            logicIssues += countOccurrences("if (.*!= true)", "src/");
            logicIssues += countOccurrences("if (.*!= false)", "src/");
            
            // Check for performance issues
            performanceIssues += countOccurrences("new ArrayList", "src/");
            performanceIssues += countOccurrences("String.*=.*+", "src/");
            performanceIssues += countOccurrences("info = info +", "src/");
            performanceIssues += countOccurrences("total = total +", "src/");
            
            // Check for code smell issues
            codeSmellIssues += countOccurrences("if (.*) {", "src/");
            codeSmellIssues += countOccurrences("} else {", "src/");
            codeSmellIssues += countOccurrences("return true;", "src/");
            codeSmellIssues += countOccurrences("return false;", "src/");
            codeSmellIssues += countOccurrences("this.", "src/");
            codeSmellIssues += countOccurrences("public void", "src/");
            codeSmellIssues += countOccurrences("public boolean", "src/");
            codeSmellIssues += countOccurrences("public String", "src/");
            codeSmellIssues += countOccurrences("public int", "src/");
            codeSmellIssues += countOccurrences("public double", "src/");
            
            // Check for documentation issues
            codeSmellIssues += countOccurrences("/\\*\\*", "src/");
            codeSmellIssues += countOccurrences("@param", "src/");
            codeSmellIssues += countOccurrences("@return", "src/");
            codeSmellIssues += countOccurrences("@throws", "src/");
            
            report.append("Style Issues Found: ").append(styleIssues).append("\n");
            report.append("Logic Issues Found: ").append(logicIssues).append("\n");
            report.append("Performance Issues Found: ").append(performanceIssues).append("\n");
            report.append("Code Smell Issues Found: ").append(codeSmellIssues).append("\n");
            report.append("Total Issues: ").append(styleIssues + logicIssues + performanceIssues + codeSmellIssues).append("\n");
            
            System.out.println("✓ Code quality analysis completed");
            System.out.println("📊 Total issues found: " + (styleIssues + logicIssues + performanceIssues + codeSmellIssues));
        } catch (Exception e) {
            report.append("ERROR: ").append(e.getMessage()).append("\n");
            System.out.println("✗ Code quality analysis failed: " + e.getMessage());
        }
        report.append("\n");
    }
    
    private int countOccurrences(String pattern, String directory) {
        try {
            ProcessBuilder pb = new ProcessBuilder("grep", "-r", pattern, directory);
            pb.directory(new File(projectDir));
            Process process = pb.start();
            
            String output = readProcessOutput(process);
            int exitCode = process.waitFor();
            
            if (exitCode == 0) {
                return output.split("\n").length;
            }
            return 0;
        } catch (Exception e) {
            return 0;
        }
    }
    
    
    private String readProcessOutput(Process process) throws IOException {
        StringBuilder output = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
            String line;
            while ((line = reader.readLine()) != null) {
                output.append(line).append("\n");
            }
        }
        return output.toString();
    }
    
    
    private void saveReport(String report) {
        try (PrintWriter writer = new PrintWriter(new FileWriter(reportFile))) {
            writer.print(report);
        } catch (IOException e) {
            System.err.println("Error saving report: " + e.getMessage());
        }
    }
    
}
