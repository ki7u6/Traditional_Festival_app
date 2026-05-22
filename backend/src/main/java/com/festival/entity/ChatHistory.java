package com.festival.entity;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class ChatHistory {
    private Integer id;
    private String sessionId;
    private String role;
    private String content;
    private Integer festivalId;
    private LocalDateTime createdAt;
}
