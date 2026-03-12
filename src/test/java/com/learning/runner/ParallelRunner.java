package com.learning.runner;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class ParallelRunner {
    @Test
    void testParallel() {
        // Run all feature files in the 'features' folder in parallel
        Results results = Runner.path("classpath:features")
                .outputCucumberJson(true)   // optional: generate JSON report
                .parallel(5);               // 5 threads

        // Verify no failures
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
