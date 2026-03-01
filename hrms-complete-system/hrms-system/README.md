# 智慧人力资源综合服务系统

## 项目概述
基于Spring Cloud微服务架构和AI技术构建的智慧人力资源综合服务系统，包含服务注册中心、配置中心、API网关、AI服务及前端页面，提供智能化人力资源管理解决方案。

## 技术栈
- 开发语言：Java 17
- 基础框架：Spring Boot 2.7.18
- 微服务框架：Spring Cloud 2021.0.9
- 服务注册与发现：Eureka
- 配置中心：Spring Cloud Config
- API网关：Spring Cloud Gateway
- AI集成：Spring AI
- 前端：HTML5、Bootstrap 5、JavaScript
- 构建工具：Maven

## 模块说明
1. **registry-server**：服务注册中心，基于Eureka，端口8761
2. **config-server**：配置中心，端口8888
3. **common**：公共模块，提供通用工具类和实体
4. **ai-service**：AI服务模块，提供简历分析和离职预测功能，端口8083
5. **api-gateway**：API网关，统一入口，端口8080
6. **frontend**：前端服务，提供Web界面，端口8084

## 环境准备
1. JDK 11
2. Maven 3.6+
3. OpenAI 兼容 API 密钥（用于AI功能，建议通过环境变量注入）

## 启动步骤
1. 安装common模块到本地仓库
   ```bash
   cd common
   mvn clean install
   ```

2. 依次启动服务
   ```bash
   # 启动注册中心
   cd registry-server
   mvn spring-boot:run
   
   # 启动配置中心
   cd config-server
   mvn spring-boot:run
   
   # 启动AI服务（需配置OpenAI API密钥）
   cd ai-service
   # 建议通过环境变量（避免把密钥写入仓库）
   # Windows PowerShell:
   #   $env:OPENAI_API_KEY="your_actual_api_key"
   # macOS/Linux:
   #   export OPENAI_API_KEY=your_actual_api_key
   mvn spring-boot:run
   
   # 启动前端服务
   cd frontend
   mvn spring-boot:run
   
   # 启动API网关
   cd api-gateway
   mvn spring-boot:run
   ```

3. 访问系统
   - 系统首页：http://localhost:8080
   - AI分析页面：http://localhost:8080/ai-analysis
   - Eureka控制台：http://localhost:8761

## 功能说明
1. 简历与职位匹配分析：输入职位描述和简历内容，AI将分析匹配度并给出建议
2. 员工离职风险预测：输入员工信息，AI将预测离职风险并提供改进建议

## 注意事项
- AI服务需要有效的OpenAI API密钥才能正常工作
- 首次启动时Maven会下载相关依赖，可能需要较长时间
- 服务启动有依赖关系，必须按上述顺序启动
