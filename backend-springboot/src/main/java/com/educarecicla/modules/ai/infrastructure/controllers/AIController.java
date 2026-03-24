package com.educarecicla.modules.ai.infrastructure.controllers;

import com.educarecicla.modules.ai.application.services.VisionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.util.Map;

@RestController
@RequestMapping("/api/ai")
@CrossOrigin(origins = "*", maxAge = 3600)
@RequiredArgsConstructor
public class AIController {

    private final VisionService visionService;

    @PostMapping("/identify")
    public ResponseEntity<Map<String, Object>> identifyMaterial(@RequestParam("image") MultipartFile image) {
        return ResponseEntity.ok(visionService.identifyMaterial(image));
    }
}
