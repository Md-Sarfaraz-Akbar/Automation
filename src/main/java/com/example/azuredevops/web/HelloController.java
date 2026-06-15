package com.example.azuredevops.web;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Small HTTP surface for smoke testing the deployed workload.
 */
@RestController
public class HelloController {

    private final String applicationName;

    public HelloController(@Value("${spring.application.name:azure-devops-demo}") String applicationName) {
        this.applicationName = applicationName;
    }

    @GetMapping("/")
    public ResponseEntity<Map<String, Object>> home() {
        return ResponseEntity.ok(buildPayload("Welcome to the Azure DevOps demo application."));
    }

    @GetMapping("/api/health")
    public ResponseEntity<Map<String, Object>> health() {
        return ResponseEntity.ok(buildPayload("Application is running."));
    }

    private Map<String, Object> buildPayload(String message) {
        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("application", applicationName);
        payload.put("message", message);
        payload.put("timestamp", Instant.now().toString());
        return payload;
    }
}
