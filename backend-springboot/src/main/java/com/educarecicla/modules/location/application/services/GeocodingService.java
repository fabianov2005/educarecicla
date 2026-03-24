package com.educarecicla.modules.location.application.services;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.Map;

@Service
@Slf4j
public class GeocodingService {

    private final RestTemplate restTemplate = new RestTemplate();
    private static final String NOMINATIM_URL = "https://nominatim.openstreetmap.org/reverse?format=json&lat={lat}&lon={lon}";

    public String getAddress(double lat, double lon) {
        try {
            log.info("Fetching address for coordinates: {}, {}", lat, lon);
            // Nominatim requires a User-Agent header for public API usage
            // In a real app, this would be set in a proper RestTemplate bean configuration
            Map<String, Object> response = restTemplate.getForObject(NOMINATIM_URL, Map.class, lat, lon);

            if (response != null && response.containsKey("display_name")) {
                return (String) response.get("display_name");
            }
        } catch (Exception e) {
            log.error("Error fetching address from Nominatim", e);
        }
        return "Endereço não identificado";
    }
}
