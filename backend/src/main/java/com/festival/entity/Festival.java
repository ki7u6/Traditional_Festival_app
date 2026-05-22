package com.festival.entity;

import lombok.Data;

@Data
public class Festival {
    private Integer id;
    private String name;
    private String category;
    private String lunarDate;
    private String solarDate;
    private String origin;
    private String customs;
    private String foods;
    private String meaning;
    private String emoji;
}
