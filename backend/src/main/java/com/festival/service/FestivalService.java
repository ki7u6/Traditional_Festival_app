package com.festival.service;

import com.festival.entity.Festival;
import com.festival.mapper.FestivalMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class FestivalService {

    @Autowired
    private FestivalMapper festivalMapper;

    public List<Festival> getAll() {
        return festivalMapper.findAll();
    }

    public List<Festival> getByCategory(String category) {
        return festivalMapper.findByCategory(category);
    }

    public List<Festival> search(String keyword) {
        return festivalMapper.searchByName(keyword);
    }

    public Festival getById(Integer id) {
        return festivalMapper.findById(id);
    }
}
