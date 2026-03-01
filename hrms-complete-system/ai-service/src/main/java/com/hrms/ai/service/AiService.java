package com.hrms.ai.service;

import com.hrms.common.entity.Result;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import org.springframework.web.reactive.function.client.WebClientResponseException;
import org.springframework.beans.factory.annotation.Value;

import java.util.HashMap;
import java.util.Map;

@Service
public class AiService {

    private final WebClient llmWebClient;
    private final String model;

    public AiService(WebClient llmWebClient, @Value("${llm.model:deepseek-chat}") String model) {
        this.llmWebClient = llmWebClient;
        this.model = model;
    }

    public Result<String> analyzeResumeMatch(String resumeContent, String jobDescription) {
        try {
            String prompt = String.format(
                    "请分析以下简历与职位描述的匹配度，并给出详细建议：\n" +
                            "职位描述：%s\n" +
                            "简历内容：%s\n" +
                            "分析要求：\n" +
                            "1. 计算匹配度（0-100分）\n" +
                            "2. 列出匹配的优势点\n" +
                            "3. 指出不匹配的地方\n" +
                            "4. 给出综合建议\n",
                    jobDescription,
                    resumeContent
            );

            String result = callChatCompletions(prompt);
            return Result.success(result == null ? "" : result);
        } catch (WebClientResponseException e) {
            return Result.error("简历匹配分析失败：HTTP " + e.getRawStatusCode() + " " + safeBody(e));
        } catch (Exception e) {
            return Result.error("简历匹配分析失败：" + e.getMessage());
        }
    }

    public Result<String> predictTurnoverRisk(String employeeInfo) {
        try {
            String prompt = String.format(
                    "请根据以下员工信息预测其未来6个月内的离职风险，并给出建议：\n" +
                            "员工信息：%s\n" +
                            "分析要求：\n" +
                            "1. 风险等级（低/中/高）\n" +
                            "2. 可能导致离职的关键因素\n" +
                            "3. 降低离职风险的建议措施\n",
                    employeeInfo
            );

            String result = callChatCompletions(prompt);
            return Result.success(result == null ? "" : result);
        } catch (WebClientResponseException e) {
            return Result.error("离职风险预测失败：HTTP " + e.getRawStatusCode() + " " + safeBody(e));
        } catch (Exception e) {
            return Result.error("离职风险预测失败：" + e.getMessage());
        }
    }

    private String callChatCompletions(String prompt) {
        // 采用 OpenAI 兼容的 chat/completions 请求体（DeepSeek/通义/等多数兼容提供方均支持）
        Map<String, Object> body = new HashMap<>();
        body.put("model", model);
        body.put("messages", new Object[]{
                new HashMap<String, Object>() {{
                    put("role", "user");
                    put("content", prompt);
                }}
        });
        body.put("temperature", 0.2);

        Map<String, Object> response = llmWebClient
                .post()
                .uri("/chat/completions")
                .bodyValue(body)
                .retrieve()
                .bodyToMono(new ParameterizedTypeReference<Map<String, Object>>() {})
                .block();

        if (response == null) return null;

        Object choicesObj = response.get("choices");
        if (!(choicesObj instanceof Iterable)) return null;

        Iterable<?> choices = (Iterable<?>) choicesObj;
        Object first = choices.iterator().hasNext() ? choices.iterator().next() : null;
        if (!(first instanceof Map)) return null;

        Map<?, ?> firstChoice = (Map<?, ?>) first;
        Object messageObj = firstChoice.get("message");
        if (!(messageObj instanceof Map)) return null;

        Map<?, ?> message = (Map<?, ?>) messageObj;
        Object contentObj = message.get("content");
        return contentObj == null ? null : String.valueOf(contentObj);
    }

    private String safeBody(WebClientResponseException e) {
        try {
            String s = e.getResponseBodyAsString();
            return s != null && s.length() > 800 ? s.substring(0, 800) + "..." : (s != null ? s : "");
        } catch (Exception ignored) {
            return "";
        }
    }
}

    