package com.festival.controller;

import com.festival.entity.Festival;
import com.festival.entity.Result;
import com.festival.service.FestivalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/festivals")
@CrossOrigin(origins = "*")
public class FestivalController {

    @Autowired
    private FestivalService festivalService;

    // 获取所有节日
    @GetMapping
    public Result<List<Festival>> getAll() {
        return Result.success(festivalService.getAll());
    }

    // 按分类查询
    @GetMapping("/category/{category}")
    public Result<List<Festival>> getByCategory(@PathVariable String category) {
        return Result.success(festivalService.getByCategory(category));
    }

    // 搜索节日
    @GetMapping("/search")
    public Result<List<Festival>> search(@RequestParam String keyword) {
        return Result.success(festivalService.search(keyword));
    }

    // 获取节日详情
    @GetMapping("/{id}")
    public Result<Festival> getById(@PathVariable Integer id) {
        return Result.success(festivalService.getById(id));
    }
}
