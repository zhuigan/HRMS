# HRMS 系统 IDE 运行指南（IntelliJ IDEA）

## 前提条件

- ✅ IntelliJ IDEA（推荐 2023.x 或更高版本）
- ✅ JDK 17
- ✅ Maven 3.6+

## 第一步：导入项目

1. 打开 IntelliJ IDEA
2. 选择 `File` → `Open`
3. 选择 `hrms-complete-system` 文件夹
4. 点击 `OK`
5. 等待 Maven 自动导入依赖（右下角会显示进度）

## 第二步：配置 JDK

1. 打开 `File` → `Project Structure` (Ctrl+Alt+Shift+S)
2. 在 `Project` 标签下：
   - Project SDK: 选择 JDK 17
   - Project language level: 17
3. 点击 `OK`

## 第三步：配置 Maven

1. 打开 `File` → `Settings` (Ctrl+Alt+S)
2. 导航到 `Build, Execution, Deployment` → `Build Tools` → `Maven`
3. 确认：
   - Maven home directory: 指向你的 Maven 安装目录
   - User settings file: 如果有自定义配置，指向你的 settings.xml
4. 点击 `OK`

## 第四步：创建运行配置

### 1. Registry Server (Eureka) - 端口 8762

1. 点击右上角的 `Add Configuration...`
2. 点击 `+` → `Application`
3. 配置如下：
   - **Name**: `1-RegistryServer`
   - **Main class**: `com.hrms.registry.RegistryServerApplication`
   - **Working directory**: `$MODULE_WORKING_DIR$`
   - **Use classpath of module**: 选择 `registry-server`
   - **JRE**: 选择 JDK 17
4. 点击 `OK`

### 2. Config Server - 端口 8889

1. 点击 `+` → `Application`
2. 配置如下：
   - **Name**: `2-ConfigServer`
   - **Main class**: `com.hrms.config.ConfigServerApplication`
   - **Working directory**: `$MODULE_WORKING_DIR$`
   - **Use classpath of module**: 选择 `config-server`
   - **JRE**: 选择 JDK 17
3. 点击 `OK`

### 3. API Gateway - 端口 8080

1. 点击 `+` → `Application`
2. 配置如下：
   - **Name**: `3-ApiGateway`
   - **Main class**: `com.hrms.gateway.ApiGatewayApplication`
   - **Working directory**: `$MODULE_WORKING_DIR$`
   - **Use classpath of module**: 选择 `api-gateway`
   - **JRE**: 选择 JDK 17
3. 点击 `OK`

### 4. Frontend - 端口 8084

1. 点击 `+` → `Application`
2. 配置如下：
   - **Name**: `4-Frontend`
   - **Main class**: `com.hrms.frontend.FrontendApplication`
   - **Working directory**: `$MODULE_WORKING_DIR$`
   - **Use classpath of module**: 选择 `frontend`
   - **JRE**: 选择 JDK 17
3. 点击 `OK`

### 5. AI Service - 端口 8083 ⚠️ 重要

1. 点击 `+` → `Application`
2. 配置如下：
   - **Name**: `5-AiService`
   - **Main class**: `com.hrms.ai.AiServiceApplication`
   - **Working directory**: `$MODULE_WORKING_DIR$`
   - **Use classpath of module**: 选择 `ai-service`
   - **JRE**: 选择 JDK 17
   
3. **关键步骤：配置环境变量**
   - 点击 `Environment variables` 右侧的文件夹图标
   - 点击 `+` 添加以下环境变量：
     ```
     OPENAI_API_KEY=sk-2fcf7fad4d444dabba4c97e51a836239
     LLM_BASE_URL=https://dashscope.aliyuncs.com/compatible-mode/v1
     LLM_MODEL=qwen-turbo
     ```
   - 或者直接在输入框中输入（用分号分隔）：
     ```
     OPENAI_API_KEY=sk-2fcf7fad4d444dabba4c97e51a836239;LLM_BASE_URL=https://dashscope.aliyuncs.com/compatible-mode/v1;LLM_MODEL=qwen-turbo
     ```
   
4. 点击 `OK`

## 第五步：启动服务（按顺序）

### 重要：必须按照以下顺序启动！

1. **启动 Registry Server**
   - 选择 `1-RegistryServer` 配置
   - 点击绿色运行按钮 ▶️
   - 等待看到日志：`Started RegistryServerApplication`
   - 访问 http://localhost:8762 确认 Eureka 控制台可以打开

2. **启动 Config Server**
   - 选择 `2-ConfigServer` 配置
   - 点击绿色运行按钮 ▶️
   - 等待看到日志：`Started ConfigServerApplication`
   - 在 Eureka 控制台应该能看到 CONFIG-SERVER 已注册

3. **启动 API Gateway**
   - 选择 `3-ApiGateway` 配置
   - 点击绿色运行按钮 ▶️
   - 等待看到日志：`Started ApiGatewayApplication`

4. **启动 Frontend**
   - 选择 `4-Frontend` 配置
   - 点击绿色运行按钮 ▶️
   - 等待看到日志：`Started FrontendApplication`

5. **启动 AI Service**
   - 选择 `5-AiService` 配置
   - 点击绿色运行按钮 ▶️
   - 等待看到日志：`Started AiServiceApplication`

## 第六步：验证所有服务

1. **访问 Eureka 控制台**：http://localhost:8762
   - 应该看到 5 个服务都已注册：
     - CONFIG-SERVER
     - API-GATEWAY
     - FRONTEND
     - AI-SERVICE

2. **访问前端页面**：http://localhost:8080
   - 应该能看到系统首页

3. **访问 AI 分析页面**：http://localhost:8080/ai-analysis
   - 应该能看到 AI 分析界面

## 常见问题解决

### 问题1：找不到主类

**错误信息**：`Error: Could not find or load main class`

**解决方法**：
1. 右键点击项目根目录 → `Maven` → `Reload Project`
2. `Build` → `Rebuild Project`
3. 确认 `Use classpath of module` 选择了正确的模块

### 问题2：端口被占用

**错误信息**：`Port 8762 is already in use`

**解决方法**：
1. 检查是否有其他实例在运行
2. 在 IDE 的 `Run` 窗口中停止所有运行的服务
3. 或者在命令行中查找并停止占用端口的进程：
   ```powershell
   netstat -ano | findstr :8762
   taskkill /PID <进程ID> /F
   ```

### 问题3：Maven 依赖下载失败

**解决方法**：
1. 检查网络连接
2. 在 `pom.xml` 上右键 → `Maven` → `Reimport`
3. 清理并重新构建：
   ```
   mvn clean install -DskipTests
   ```

### 问题4：AI Service 启动后调用失败

**可能原因**：
- 环境变量没有配置
- API Key 无效

**解决方法**：
1. 检查 AI Service 的运行配置中是否添加了环境变量
2. 查看 AI Service 的控制台日志，看是否有错误信息
3. 确认 API Key 是否正确且有余额

### 问题5：服务启动后无法注册到 Eureka

**解决方法**：
1. 确认 Registry Server 已经启动
2. 检查配置文件中的 Eureka 地址是否正确（http://localhost:8762/eureka/）
3. 等待 30 秒，服务会自动重试注册

## 快速启动脚本（可选）

如果你想一次性启动所有服务，可以创建一个 Compound 配置：

1. 点击 `Add Configuration...`
2. 点击 `+` → `Compound`
3. **Name**: `All Services`
4. 点击 `+` 添加以下配置（按顺序）：
   - 1-RegistryServer
   - 2-ConfigServer
   - 3-ApiGateway
   - 4-Frontend
   - 5-AiService
5. 点击 `OK`

注意：使用 Compound 配置时，服务会并行启动，可能会导致依赖问题。建议还是按顺序手动启动。

## 调试技巧

### 1. 查看日志

每个服务的日志都会显示在 IDE 底部的 `Run` 窗口中。可以通过标签切换不同服务的日志。

### 2. 设置断点

在代码中点击行号左侧设置断点，然后使用 Debug 模式启动服务（点击绿色虫子图标 🐛）。

### 3. 热重载

修改代码后，可以使用 `Build` → `Build Project` (Ctrl+F9) 来热重载更改，无需重启服务。

## 停止服务

1. 在 IDE 底部的 `Run` 窗口中
2. 点击红色停止按钮 ⏹️
3. 或者按 Ctrl+F2

建议按相反顺序停止服务：
1. AI Service
2. Frontend
3. API Gateway
4. Config Server
5. Registry Server

## 配置文件位置

如果需要修改配置：

- Registry Server: `registry-server/src/main/resources/application.yml`
- Config Server: `config-server/src/main/resources/application.yml`
- API Gateway: `api-gateway/src/main/resources/bootstrap.yml`
- Frontend: `frontend/src/main/resources/application.yml`
- AI Service: `ai-service/src/main/resources/bootstrap.yml`

## 成功标志

当所有服务都成功启动后，你应该能看到：

1. ✅ Eureka 控制台显示 4 个服务实例
2. ✅ 前端页面可以正常访问
3. ✅ AI 分析功能可以正常使用
4. ✅ 所有服务的日志中没有 ERROR 级别的错误

## 需要帮助？

如果遇到问题：
1. 检查所有服务的控制台日志
2. 确认端口没有被占用
3. 确认 JDK 版本是 17
4. 确认 Maven 依赖已正确下载
5. 查看 `启动指南.md` 和 `前端使用指南.md`
