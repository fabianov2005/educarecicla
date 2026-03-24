package com.educarecicla.modules.content.infrastructure.controllers;

import com.educarecicla.modules.content.application.dto.ContentDTOs.*;
import com.educarecicla.modules.content.domain.Category;
import com.educarecicla.modules.content.domain.Content;
import com.educarecicla.modules.content.domain.CategoryRepository;
import com.educarecicla.modules.content.domain.ContentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/contents")
@CrossOrigin(origins = "*", maxAge = 3600)
public class ContentController {

    @Autowired
    private ContentRepository contentRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @GetMapping
    public List<ContentResponse> getAllContents() {
        return contentRepository.findAll().stream()
                .map(c -> ContentResponse.builder()
                        .id(c.getId())
                        .title(c.getTitle())
                        .body(c.getBody())
                        .categoryId(c.getCategory().getId())
                        .build())
                .collect(Collectors.collectingAndThen(Collectors.toList(), List::copyOf));
    }

    @GetMapping("/categories")
    public List<CategoryResponse> getAllCategories() {
        return categoryRepository.findAll().stream()
                .map(cat -> CategoryResponse.builder()
                        .id(cat.getId())
                        .name(cat.getName())
                        .description(cat.getDescription())
                        .build())
                .collect(Collectors.toList());
    }

    @PostMapping
    public ResponseEntity<?> createContent(@RequestBody ContentCreateRequest request) {
        Category category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new RuntimeException("Category not found"));

        Content content = Content.builder()
                .title(request.getTitle())
                .body(request.getBody())
                .category(category)
                .build();

        contentRepository.save(content);
        return ResponseEntity.ok("Content created successfully");
    }
}
