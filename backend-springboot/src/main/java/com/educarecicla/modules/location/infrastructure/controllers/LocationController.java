package com.educarecicla.modules.location.infrastructure.controllers;

import com.educarecicla.modules.location.application.services.GeocodingService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/location")
@CrossOrigin(origins = "*", maxAge = 3600)
@RequiredArgsConstructor
public class LocationController {

    private final GeocodingService geocodingService;

    @GetMapping("/impact-report")
    public Map<String, Object> getImpactReport(@RequestParam double lat, @RequestParam double lon) {
        return Map.of(
                "region", geocodingService.getAddress(lat, lon),
                "recyclingRate", 24.5,
                "landfillVolume", "1.2 toneladas/dia",
                "co2Averted", "450 kg/mês",
                "jobsCreated", 12,
                "message", "Ótimo trabalho! Sua região está pronta para reciclagem.");
    }
}
