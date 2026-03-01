package com.hrms.ai.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpHeaders;
import org.springframework.util.StringUtils;
import org.springframework.web.reactive.function.client.WebClient;

@Configuration
public class LlmClientConfig {

    @Bean
    public WebClient llmWebClient(
            WebClient.Builder builder,
            @Value("${llm.base-url:https://api.openai.com/v1}") String baseUrl,
            @Value("${llm.api-key:}") String apiKey
    ) {
        WebClient.Builder b = builder.baseUrl(baseUrl);
        if (StringUtils.hasText(apiKey)) {
            b.defaultHeader(HttpHeaders.AUTHORIZATION, "Bearer " + apiKey);
        }
        return b.build();
    }
}

