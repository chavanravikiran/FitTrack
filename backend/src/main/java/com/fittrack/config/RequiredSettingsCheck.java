package com.fittrack.config;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.env.EnvironmentPostProcessor;
import org.springframework.core.env.ConfigurableEnvironment;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Fails fast, before any bean is created, when the dev or prod profile still contains placeholder
 * (REPLACE_ME_...) or empty values for required settings, and names exactly which keys to fix in
 * which file.
 */
public class RequiredSettingsCheck implements EnvironmentPostProcessor {

    static final String MARKER = "REPLACE_ME";

    private static final List<String> REQUIRED = List.of(
            "spring.datasource.url",
            "spring.datasource.username",
            "spring.datasource.password",
            "app.jwt.secret",
            "app.frontend-url",
            "app.cors.allowed-origins",
            "app.storage.s3.bucket",
            "app.storage.s3.region");

    @Override
    public void postProcessEnvironment(ConfigurableEnvironment env, SpringApplication application) {
        List<String> active = Arrays.asList(env.getActiveProfiles());
        String profile = active.contains("prod") ? "prod" : active.contains("dev") ? "dev" : null;
        if (profile == null) {
            return; // local profile is ready to run as-is
        }
        List<String> toFix = new ArrayList<>();
        for (String key : REQUIRED) {
            String value;
            try {
                value = env.getProperty(key);
            } catch (IllegalArgumentException unresolvedPlaceholder) {
                value = null;
            }
            if (value == null || value.isBlank() || value.contains(MARKER) || value.contains("${")) {
                toFix.add(key);
            }
        }
        if (!toFix.isEmpty()) {
            throw new IllegalStateException("Profile '" + profile + "' is not configured yet. Replace the REPLACE_ME_... values in "
                    + "application-" + profile + ".yml for: " + String.join(", ", toFix));
        }
    }
}
