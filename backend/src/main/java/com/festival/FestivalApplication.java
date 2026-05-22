package com.festival;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class FestivalApplication {
    public static void main(String[] args) {
        SpringApplication.run(FestivalApplication.class, args);
        System.out.println("========================================");
        System.out.println("🏮 华节志后端启动成功！");
        System.out.println("📌 接口地址: http://localhost:8080");
        System.out.println("========================================");
    }
}
