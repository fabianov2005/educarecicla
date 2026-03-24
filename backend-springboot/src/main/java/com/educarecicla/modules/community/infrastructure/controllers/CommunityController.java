package com.educarecicla.modules.community.infrastructure.controllers;

import com.educarecicla.modules.community.domain.SocialPost;
import com.educarecicla.modules.community.domain.SocialPostRepository;
import com.educarecicla.modules.community.application.dto.PostCreateRequest;
import com.educarecicla.modules.auth.infrastructure.security.UserDetailsImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/community")
@CrossOrigin(origins = "*", maxAge = 3600)
public class CommunityController {

    @Autowired
    private SocialPostRepository socialPostRepository;

    @GetMapping("/posts")
    public List<SocialPost> getAllPosts() {
        return socialPostRepository.findAllByOrderByCreatedAtDesc();
    }

    @PostMapping("/posts")
    public ResponseEntity<?> createPost(@RequestBody PostCreateRequest request) {
        UserDetailsImpl userDetails = (UserDetailsImpl) SecurityContextHolder.getContext().getAuthentication()
                .getPrincipal();

        SocialPost post = SocialPost.builder()
                .userId(userDetails.getId())
                .username(userDetails.getUsername())
                .content(request.getContent())
                .imageUrl(request.getImageUrl())
                .build();

        socialPostRepository.save(post);
        return ResponseEntity.ok(post);
    }
}
