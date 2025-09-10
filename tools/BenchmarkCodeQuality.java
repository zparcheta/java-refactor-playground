import java.io.*;
import java.nio.file.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.regex.Pattern;

public class BenchmarkCodeQuality {
    private String projectDir;
    private String resultsFile;
    private Map<String, Object> results;
    
    public BenchmarkCodeQuality() {
        // Get the parent directory (project root) since we run from tools/
        String currentDir = System.getProperty("user.dir");
        if (currentDir.endsWith("/tools")) {
            this.projectDir = currentDir.substring(0, currentDir.length() - 6);
        } else {
            this.projectDir = currentDir;
        }
        this.resultsFile = this.projectDir + "/benchmark_results.json";
        this.results = new HashMap<>();
    }
    
    public static void main(String[] args) {
        if (args.length < 2) {
            System.out.println("Usage: java BenchmarkCodeQuality <stage> <description>");
            System.out.println("Stages: initial, post-autofix, post-ai");
            System.exit(1);
        }
        
        String stage = args[0];
        String description = args[1];
        
        BenchmarkCodeQuality benchmark = new BenchmarkCodeQuality();
        benchmark.recordStage(stage, description);
    }
    
    public void recordStage(String stage, String description) {
        System.out.println("📊 Recording stage: " + stage);
        System.out.println("🔍 Running code quality analysis...");
        
        // Run analysis
        runAnalysis();
        
        // Record results
        Map<String, Object> stageData = new HashMap<>();
        stageData.put("timestamp", LocalDateTime.now().toString());
        stageData.put("description", description);
        stageData.put("metrics", results);
        
        // Load existing results
        Map<String, Object> allResults = loadResults();
        if (allResults == null) {
            allResults = new HashMap<>();
            allResults.put("stages", new ArrayList<>());
        }
        
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> stages = (List<Map<String, Object>>) allResults.get("stages");
        stages.add(stageData);
        
        // Save results
        saveResults(allResults);
        
        System.out.println("✅ Stage '" + stage + "' recorded successfully");
    }
    
    private void runAnalysis() {
        try {
            // Run the analysis tool directly
            ProcessBuilder pb = new ProcessBuilder("java", "AnalyzeCodeQuality");
            pb.directory(new File(projectDir + "/tools"));
            Process process = pb.start();
            
            String output = readProcessOutput(process);
            int exitCode = process.waitFor();
            
            // Parse metrics from output
            parseMetrics(output);
            
        } catch (Exception e) {
            System.err.println("Error running analysis: " + e.getMessage());
        }
    }
    
    private void parseMetrics(String output) {
        // Parse metrics from our custom analysis output
        int styleIssues = extractNumber(output, "Style Issues Found: ");
        int logicIssues = extractNumber(output, "Logic Issues Found: ");
        int performanceIssues = extractNumber(output, "Performance Issues Found: ");
        int totalIssues = extractNumber(output, "Total issues found: ");
        
        // Also check for compilation status
        boolean compilationSuccess = output.contains("Result: SUCCESS");
        int compilationErrors = compilationSuccess ? 0 : 1;
        
        results.put("style_issues", styleIssues);
        results.put("logic_issues", logicIssues);
        results.put("performance_issues", performanceIssues);
        results.put("compilation_errors", compilationErrors);
        results.put("total_issues", totalIssues);
        
        System.out.println("📊 Metrics parsed:");
        System.out.println("   Style issues: " + styleIssues);
        System.out.println("   Logic issues: " + logicIssues);
        System.out.println("   Performance issues: " + performanceIssues);
        System.out.println("   Compilation errors: " + compilationErrors);
        System.out.println("   Total issues: " + totalIssues);
        
        System.out.println("✅ Stage recorded with " + totalIssues + " total errors");
    }
    
    private int extractNumber(String text, String prefix) {
        try {
            int startIndex = text.indexOf(prefix);
            if (startIndex != -1) {
                startIndex += prefix.length();
                int endIndex = text.indexOf("\n", startIndex);
                if (endIndex == -1) endIndex = text.length();
                String numberStr = text.substring(startIndex, endIndex).trim();
                return Integer.parseInt(numberStr);
            }
        } catch (Exception e) {
            // Ignore parsing errors
        }
        return 0;
    }
    
    private int countOccurrences(String text, String pattern) {
        int count = 0;
        int index = 0;
        while ((index = text.indexOf(pattern, index)) != -1) {
            count++;
            index += pattern.length();
        }
        return count;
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
    
    private Map<String, Object> loadResults() {
        try {
            if (Files.exists(Paths.get(resultsFile))) {
                String content = Files.readString(Paths.get(resultsFile));
                // Simple JSON parsing (in a real implementation, use a proper JSON library)
                return parseSimpleJson(content);
            }
        } catch (Exception e) {
            System.err.println("Error loading results: " + e.getMessage());
        }
        return null;
    }
    
    private void saveResults(Map<String, Object> results) {
        try (PrintWriter writer = new PrintWriter(new FileWriter(resultsFile))) {
            writer.println("{");
            writer.println("  \"stages\": [");
            
            @SuppressWarnings("unchecked")
            List<Map<String, Object>> stages = (List<Map<String, Object>>) results.get("stages");
            for (int i = 0; i < stages.size(); i++) {
                Map<String, Object> stage = stages.get(i);
                writer.println("    {");
                writer.println("      \"timestamp\": \"" + stage.get("timestamp") + "\",");
                writer.println("      \"description\": \"" + stage.get("description") + "\",");
                writer.println("      \"metrics\": {");
                
                @SuppressWarnings("unchecked")
                Map<String, Object> metrics = (Map<String, Object>) stage.get("metrics");
                int metricCount = 0;
                for (Map.Entry<String, Object> entry : metrics.entrySet()) {
                    writer.print("        \"" + entry.getKey() + "\": " + entry.getValue());
                    if (++metricCount < metrics.size()) {
                        writer.println(",");
                    } else {
                        writer.println();
                    }
                }
                
                writer.print("      }");
                if (i < stages.size() - 1) {
                    writer.println(",");
                } else {
                    writer.println();
                }
                writer.println("    }");
            }
            
            writer.println("  ]");
            writer.println("}");
            
        } catch (IOException e) {
            System.err.println("Error saving results: " + e.getMessage());
        }
    }
    
    private Map<String, Object> parseSimpleJson(String content) {
        // Very simple JSON parsing for this demo
        Map<String, Object> result = new HashMap<>();
        List<Map<String, Object>> stages = new ArrayList<>();
        
        // Extract stages from the JSON content
        String[] lines = content.split("\n");
        Map<String, Object> currentStage = null;
        Map<String, Object> currentMetrics = null;
        
        for (String line : lines) {
            line = line.trim();
            
            if (line.contains("\"timestamp\"")) {
                if (currentStage != null) {
                    stages.add(currentStage);
                }
                currentStage = new HashMap<>();
                currentMetrics = new HashMap<>();
                currentStage.put("metrics", currentMetrics);
                
                // Extract timestamp
                String timestamp = extractValue(line);
                currentStage.put("timestamp", timestamp);
            } else if (line.contains("\"description\"")) {
                String description = extractValue(line);
                currentStage.put("description", description);
            } else if (line.contains("\"total_issues\"")) {
                String value = extractNumericValue(line);
                currentMetrics.put("total_issues", Integer.parseInt(value));
            } else if (line.contains("\"style_issues\"")) {
                String value = extractNumericValue(line);
                currentMetrics.put("style_issues", Integer.parseInt(value));
            } else if (line.contains("\"logic_issues\"")) {
                String value = extractNumericValue(line);
                currentMetrics.put("logic_issues", Integer.parseInt(value));
            } else if (line.contains("\"performance_issues\"")) {
                String value = extractNumericValue(line);
                currentMetrics.put("performance_issues", Integer.parseInt(value));
            } else if (line.contains("\"compilation_errors\"")) {
                String value = extractNumericValue(line);
                currentMetrics.put("compilation_errors", Integer.parseInt(value));
            }
        }
        
        if (currentStage != null) {
            stages.add(currentStage);
        }
        
        result.put("stages", stages);
        return result;
    }
    
    private String extractValue(String line) {
        int start = line.indexOf("\"") + 1;
        int end = line.lastIndexOf("\"");
        if (start > 0 && end > start) {
            return line.substring(start, end);
        }
        return "";
    }
    
    private String extractNumericValue(String line) {
        // Extract numeric value from lines like: "total_issues": 15,
        int colonIndex = line.indexOf(":");
        if (colonIndex != -1) {
            String value = line.substring(colonIndex + 1).trim();
            // Remove trailing comma if present
            if (value.endsWith(",")) {
                value = value.substring(0, value.length() - 1);
            }
            return value;
        }
        return "0";
    }
}
