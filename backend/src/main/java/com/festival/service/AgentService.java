package com.festival.service;

import com.festival.entity.ChatHistory;
import com.festival.entity.Festival;
import com.festival.mapper.ChatHistoryMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;

import java.util.*;

@Service
public class AgentService {

    @Value("${deepseek.api-key}")
    private String apiKey;

    @Value("${deepseek.api-url}")
    private String apiUrl;

    @org.springframework.beans.factory.annotation.Autowired
    private ChatHistoryMapper chatHistoryMapper;

    public String chat(String userMessage, String sessionId, Festival festival) {
        // 1. 保存用户消息
        ChatHistory userHistory = new ChatHistory();
        userHistory.setSessionId(sessionId);
        userHistory.setRole("user");
        userHistory.setContent(userMessage);
        if (festival != null) userHistory.setFestivalId(festival.getId());
        chatHistoryMapper.insert(userHistory);

        // 2. 构建系统提示词
        String systemPrompt = buildSystemPrompt(festival);

        // 3. 获取历史对话
        List<ChatHistory> histories = chatHistoryMapper.findBySessionId(sessionId);

        // 4. 构建请求体
        List<Map<String, String>> messages = new ArrayList<>();
        for (ChatHistory h : histories) {
            Map<String, String> msg = new HashMap<>();
            msg.put("role", h.getRole());
            msg.put("content", h.getContent());
            messages.add(msg);
        }

        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("model", "deepseek-chat");
        requestBody.put("messages", messages);
        requestBody.put("system", systemPrompt);
        requestBody.put("max_tokens", 1000);

        // 5. 调用DeepSeek API
        try {
            WebClient client = WebClient.builder()
                    .baseUrl(apiUrl)
                    .defaultHeader(HttpHeaders.AUTHORIZATION, "Bearer " + apiKey)
                    .defaultHeader(HttpHeaders.CONTENT_TYPE, MediaType.APPLICATION_JSON_VALUE)
                    .build();

            Map<?, ?> response = client.post()
                    .bodyValue(requestBody)
                    .retrieve()
                    .bodyToMono(Map.class)
                    .block();

            String aiReply = "";
            if (response != null && response.containsKey("choices")) {
                List<?> choices = (List<?>) response.get("choices");
                if (!choices.isEmpty()) {
                    Map<?, ?> choice = (Map<?, ?>) choices.get(0);
                    Map<?, ?> message = (Map<?, ?>) choice.get("message");
                    aiReply = (String) message.get("content");
                }
            }

            // 6. 保存AI回复
            ChatHistory aiHistory = new ChatHistory();
            aiHistory.setSessionId(sessionId);
            aiHistory.setRole("assistant");
            aiHistory.setContent(aiReply);
            chatHistoryMapper.insert(aiHistory);

            return aiReply;

        } catch (Exception e) {
            return "抱歉，AI服务暂时不可用：" + e.getMessage();
        }
    }

    private String buildSystemPrompt(Festival festival) {
        StringBuilder sb = new StringBuilder();
        sb.append("你是华节志传统节日文化平台的AI助手，名叫\"立节\"，你精通中华传统节日文化。\n\n");
        if (festival != null) {
            sb.append("当前用户正在查看【").append(festival.getName()).append("】节日，相关信息：\n");
            sb.append("起源：").append(festival.getOrigin()).append("\n");
            sb.append("习俗：").append(festival.getCustoms()).append("\n");
            sb.append("食物：").append(festival.getFoods()).append("\n");
            sb.append("意义：").append(festival.getMeaning()).append("\n\n");
        }
        sb.append("请用温和亲切的语气回答，适当引用诗词，回答要有文化深度，适当使用emoji。");
        return sb.toString();
    }
}
