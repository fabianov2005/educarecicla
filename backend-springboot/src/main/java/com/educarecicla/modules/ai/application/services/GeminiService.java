package com.educarecicla.modules.ai.application.services;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * Calls the Google Gemini API (gemini-1.5-flash) to obtain reuse suggestions
 * for each material detected by YOLO.
 *
 * Set the API key via environment variable GEMINI_API_KEY or in
 * application.properties:
 * gemini.api-key=YOUR_KEY
 */
@Service
@Slf4j
public class GeminiService {

    private static final String GEMINI_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=";

    @Value("${gemini.api-key:}")
    private String apiKey;

    private final ObjectMapper mapper = new ObjectMapper();

    /**
     * Given a list of detected object labels (e.g. ["bottle", "cup", "book"]),
     * calls Gemini and returns a map of label → list of reuse tips in Portuguese.
     *
     * Returns an empty map if the API key is missing or the call fails.
     */
    public Map<String, List<String>> getSuggestionsForAll(List<String> labels) {
        if (apiKey == null || apiKey.isBlank()) {
            log.warn("GEMINI_API_KEY not configured – skipping Gemini enrichment.");
            return Collections.emptyMap();
        }
        if (labels.isEmpty())
            return Collections.emptyMap();

        try {
            String prompt = buildPrompt(labels);
            String rawResponse = callGemini(prompt);
            return parseResponse(rawResponse, labels);
        } catch (Exception e) {
            log.error("Gemini API call failed: {}", e.getMessage());
            return Collections.emptyMap();
        }
    }

    // -------------------------------------------------------------------------
    // Private helpers
    // -------------------------------------------------------------------------

    private String buildPrompt(List<String> labels) {
        StringBuilder sb = new StringBuilder();
        sb.append("Você é um especialista em reciclagem e reutilização de materiais no Brasil.\n\n");
        sb.append("Foram detectados os seguintes objetos em uma imagem:\n");
        for (String label : labels) {
            sb.append("- ").append(label).append("\n");
        }
        sb.append(
                "\nPara CADA objeto listado acima, forneça EXATAMENTE 3 dicas práticas e criativas de reutilização ou descarte correto em português brasileiro.\n\n");
        sb.append("Responda em formato JSON puro (sem markdown, sem ```) com a seguinte estrutura:\n");
        sb.append("{\n");
        sb.append("  \"sugestoes\": {\n");
        for (int i = 0; i < labels.size(); i++) {
            sb.append("    \"").append(labels.get(i)).append("\": [\"dica 1\", \"dica 2\", \"dica 3\"]");
            if (i < labels.size() - 1)
                sb.append(",");
            sb.append("\n");
        }
        sb.append("  }\n}\n");
        return sb.toString();
    }

    private String callGemini(String prompt) throws IOException {
        URL url = new URL(GEMINI_URL + apiKey);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        conn.setDoOutput(true);
        conn.setConnectTimeout(10_000);
        conn.setReadTimeout(20_000);

        // Build request body
        String body = "{"
                + "\"contents\":[{"
                + "  \"parts\":[{\"text\":" + mapper.writeValueAsString(prompt) + "}]"
                + "}],"
                + "\"generationConfig\":{"
                + "  \"temperature\":0.7,"
                + "  \"maxOutputTokens\":2048"
                + "}"
                + "}";

        try (OutputStream os = conn.getOutputStream()) {
            os.write(body.getBytes(StandardCharsets.UTF_8));
        }

        int status = conn.getResponseCode();
        InputStream is = (status < 400) ? conn.getInputStream() : conn.getErrorStream();
        String response = new String(is.readAllBytes(), StandardCharsets.UTF_8);

        if (status >= 400) {
            throw new IOException("Gemini API HTTP " + status + ": " + response);
        }
        return response;
    }

    private Map<String, List<String>> parseResponse(String rawResponse, List<String> labels) {
        try {
            JsonNode root = mapper.readTree(rawResponse);
            // Navigate: candidates[0].content.parts[0].text
            String text = root
                    .path("candidates").get(0)
                    .path("content")
                    .path("parts").get(0)
                    .path("text").asText();

            // Strip markdown code fences if Gemini added them
            text = text.replaceAll("```json\\s*", "").replaceAll("```\\s*", "").trim();

            JsonNode json = mapper.readTree(text);
            JsonNode suggestions = json.path("sugestoes");

            Map<String, List<String>> result = new LinkedHashMap<>();
            for (String label : labels) {
                JsonNode tips = suggestions.path(label);
                if (tips.isArray()) {
                    List<String> list = new ArrayList<>();
                    tips.forEach(t -> list.add(t.asText()));
                    result.put(label, list);
                }
            }
            return result;

        } catch (Exception e) {
            log.error("Failed to parse Gemini response: {}", e.getMessage());
            return Collections.emptyMap();
        }
    }
}
