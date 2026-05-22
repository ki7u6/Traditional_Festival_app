package com.festival.mapper;

import com.festival.entity.Festival;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface FestivalMapper {
    List<Festival> findAll();
    List<Festival> findByCategory(@Param("category") String category);
    List<Festival> searchByName(@Param("keyword") String keyword);
    Festival findById(@Param("id") Integer id);
}
