package com.festival.controller;

import com.festival.entity.Festival;
import com.festival.entity.Result;
import com.festival.service.AgentService;
import com.festival.service.FestivalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/agent")
@CrossOrigin(origins = "*")
public class AgentController {

    @Autowired
    private AgentService agentService;

    @Autowired
    private FestivalService festivalService;

    @PostMapping("/chat")
    public Result<String> chat(@RequestBody Map<String, Object> body) {
        String message = (String) body.get("message");
        String sessionId = (String) body.getOrDefault("sessionId", "default");
        Integer festivalId = body.get("festivalId") != null
                ? Integer.parseInt(body.get("festivalId").toString()) : null;

        Festival festival = festivalId != null ? festivalService.getById(festivalId) : null;
        String reply = agentService.chat(message, sessionId, festival);
        return Result.success(reply);
    }
}
