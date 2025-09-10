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
        this.projectDir = System.getProperty("user.dir");
        this.resultsFile = "benchmark_results.json";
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
            ProcessBuilder pb = new ProcessBuilder("java", "tools/analyze_code_quality.java");
            pb.directory(new File(projectDir));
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
        // Parse various metrics from the analysis output
        int checkstyleViolations = countOccurrences(output, "violation");
        int spotbugsBugs = countOccurrences(output, "bug");
        int pmdViolations = countOccurrences(output, "PMD");
        int testFailures = countOccurrences(output, "FAILURE");
        int testErrors = countOccurrences(output, "ERROR");
        
        results.put("checkstyle_violations", checkstyleViolations);
        results.put("spotbugs_bugs", spotbugsBugs);
        results.put("pmd_violations", pmdViolations);
        results.put("test_failures", testFailures);
        results.put("test_errors", testErrors);
        results.put("total_issues", checkstyleViolations + spotbugsBugs + pmdViolations);
        
        System.out.println("✅ Stage recorded with " + results.get("total_issues") + " total errors");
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
        result.put("stages", new ArrayList<>());
        return result;
    }
}
