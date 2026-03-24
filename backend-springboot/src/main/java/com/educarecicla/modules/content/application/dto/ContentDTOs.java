package com.educarecicla.modules.content.application.dto;

import lombok.*;
import java.util.List;

public class ContentDTOs {

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class CategoryResponse {
        private Long id;
        private String name;
        private String description;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ContentResponse {
        private Long id;
        private String title;
        private String body;
        private Long categoryId;
    }

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class ContentCreateRequest {
        private String title;
        private String body;
        private Long categoryId;
    }
}
