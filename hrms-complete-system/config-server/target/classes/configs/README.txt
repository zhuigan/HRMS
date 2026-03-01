此目录用于 Spring Cloud Config Server 的 native 模式配置源。

当前工程在 `config-server/src/main/resources/application.yml` 中配置：
`spring.cloud.config.server.native.search-locations: classpath:/configs`

如需让配置中心向各服务下发配置，可在此目录添加例如：
- `ai-service.yml`
- `api-gateway.yml`
- `frontend.yml`

