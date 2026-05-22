package com.festival.mapper;

import com.festival.entity.ChatHistory;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface ChatHistoryMapper {
    void insert(ChatHistory chatHistory);
    List<ChatHistory> findBySessionId(@Param("sessionId") String sessionId);
}
