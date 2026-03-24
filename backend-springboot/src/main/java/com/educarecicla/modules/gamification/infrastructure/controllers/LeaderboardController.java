package com.educarecicla.modules.gamification.infrastructure.controllers;

import com.educarecicla.modules.gamification.domain.UserProgress;
import com.educarecicla.modules.gamification.domain.UserProgressRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/gamification/leaderboard")
@CrossOrigin(origins = "*", maxAge = 3600)
public class LeaderboardController {

    @Autowired
    private UserProgressRepository userProgressRepository;

    @GetMapping
    public List<UserProgress> getLeaderboard(@RequestParam(defaultValue = "10") int limit) {
        return userProgressRepository.findAll(PageRequest.of(0, limit, Sort.by(Sort.Direction.DESC, "points")))
                .getContent();
    }
}
