package com.hrms.ai.controller;

import com.hrms.ai.service.AiService;
import com.hrms.common.entity.Result;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/ai")
public class AiController {

    private final AiService aiService;

    public AiController(AiService aiService) {
        this.aiService = aiService;
    }

    @PostMapping("/analyze/resume")
    public Result<String> analyzeResumeMatch(
            @RequestParam String resumeContent,
            @RequestParam String jobDescription
    ) {
        return aiService.analyzeResumeMatch(resumeContent, jobDescription);
    }

    @PostMapping("/predict/turnover")
    public Result<String> predictTurnoverRisk(@RequestParam String employeeInfo) {
        return aiService.predictTurnoverRisk(employeeInfo);
    }
}

    