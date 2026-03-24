package com.educarecicla.modules.gamification.infrastructure.controllers;

import com.educarecicla.modules.gamification.domain.UserProgress;
import com.educarecicla.modules.gamification.domain.UserProgressRepository;
import com.educarecicla.modules.auth.infrastructure.security.UserDetailsImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/gamification")
@CrossOrigin(origins = "*", maxAge = 3600)
public class GamificationController {

    @Autowired
    private UserProgressRepository userProgressRepository;

    @GetMapping("/progress")
    public ResponseEntity<?> getUserProgress() {
        UserDetailsImpl userDetails = (UserDetailsImpl) SecurityContextHolder.getContext().getAuthentication()
                .getPrincipal();

        UserProgress progress = userProgressRepository.findByUserId(userDetails.getId())
                .orElseGet(() -> userProgressRepository.save(UserProgress.builder()
                        .userId(userDetails.getId())
                        .points(0)
                        .level(1)
                        .build()));

        return ResponseEntity.ok(progress);
    }

    @PostMapping("/add-points")
    public ResponseEntity<?> addPoints(@RequestParam Integer points) {
        UserDetailsImpl userDetails = (UserDetailsImpl) SecurityContextHolder.getContext().getAuthentication()
                .getPrincipal();

        UserProgress progress = userProgressRepository.findByUserId(userDetails.getId())
                .orElseGet(() -> UserProgress.builder().userId(userDetails.getId()).points(0).level(1).build());

        progress.setPoints(progress.getPoints() + points);

        // Simple level up logic
        progress.setLevel((progress.getPoints() / 100) + 1);

        userProgressRepository.save(progress);
        return ResponseEntity.ok(progress);
    }
}
