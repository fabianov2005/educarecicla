package com.educarecicla.modules.community.application.dto;

import lombok.Data;

@Data
public class PostCreateRequest {
    private String content;
    private String imageUrl;
}
