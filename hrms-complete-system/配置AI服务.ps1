# HRMS AI 服务配置脚本
# 使用方法：在 PowerShell 中运行此脚本

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "   HRMS AI 服务配置向导" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "请选择要使用的 LLM 服务：" -ForegroundColor Yellow
Write-Host "1. DeepSeek（推荐，便宜，国内可用）"
Write-Host "2. OpenAI（需要国际网络）"
Write-Host "3. 阿里云通义千问（国内可用）"
Write-Host "4. 自定义配置"
Write-Host ""

$choice = Read-Host "请输入选项 (1-4)"

switch ($choice) {
    "1" {
        Write-Host "`n配置 DeepSeek..." -ForegroundColor Green
        $apiKey = Read-Host "请输入你的 DeepSeek API Key"
        
        if ([string]::IsNullOrWhiteSpace($apiKey)) {
            Write-Host "错误：API Key 不能为空！" -ForegroundColor Red
            Write-Host "请访问 https://platform.deepseek.com/ 获取 API Key" -ForegroundColor Yellow
            exit
        }
        
        $env:OPENAI_API_KEY = $apiKey
        $env:LLM_BASE_URL = "https://api.deepseek.com/v1"
        $env:LLM_MODEL = "deepseek-chat"
        
        Write-Host "`n✓ DeepSeek 配置成功！" -ForegroundColor Green
        Write-Host "  API Key: $($apiKey.Substring(0, 10))..." -ForegroundColor Gray
        Write-Host "  Base URL: https://api.deepseek.com/v1" -ForegroundColor Gray
        Write-Host "  Model: deepseek-chat" -ForegroundColor Gray
    }
    
    "2" {
        Write-Host "`n配置 OpenAI..." -ForegroundColor Green
        $apiKey = Read-Host "请输入你的 OpenAI API Key"
        
        if ([string]::IsNullOrWhiteSpace($apiKey)) {
            Write-Host "错误：API Key 不能为空！" -ForegroundColor Red
            Write-Host "请访问 https://platform.openai.com/ 获取 API Key" -ForegroundColor Yellow
            exit
        }
        
        $env:OPENAI_API_KEY = $apiKey
        $env:LLM_BASE_URL = "https://api.openai.com/v1"
        $env:LLM_MODEL = "gpt-3.5-turbo"
        
        Write-Host "`n✓ OpenAI 配置成功！" -ForegroundColor Green
        Write-Host "  API Key: $($apiKey.Substring(0, 10))..." -ForegroundColor Gray
        Write-Host "  Base URL: https://api.openai.com/v1" -ForegroundColor Gray
        Write-Host "  Model: gpt-3.5-turbo" -ForegroundColor Gray
    }
    
    "3" {
        Write-Host "`n配置阿里云通义千问..." -ForegroundColor Green
        $apiKey = Read-Host "请输入你的 DashScope API Key"
        
        if ([string]::IsNullOrWhiteSpace($apiKey)) {
            Write-Host "错误：API Key 不能为空！" -ForegroundColor Red
            Write-Host "请访问 https://dashscope.console.aliyun.com/ 获取 API Key" -ForegroundColor Yellow
            exit
        }
        
        $env:OPENAI_API_KEY = $apiKey
        $env:LLM_BASE_URL = "https://dashscope.aliyuncs.com/compatible-mode/v1"
        $env:LLM_MODEL = "qwen-turbo"
        
        Write-Host "`n✓ 阿里云通义千问配置成功！" -ForegroundColor Green
        Write-Host "  API Key: $($apiKey.Substring(0, 10))..." -ForegroundColor Gray
        Write-Host "  Base URL: https://dashscope.aliyuncs.com/compatible-mode/v1" -ForegroundColor Gray
        Write-Host "  Model: qwen-turbo" -ForegroundColor Gray
    }
    
    "4" {
        Write-Host "`n自定义配置..." -ForegroundColor Green
        $apiKey = Read-Host "请输入 API Key"
        $baseUrl = Read-Host "请输入 Base URL (例如: https://api.example.com/v1)"
        $model = Read-Host "请输入模型名称 (例如: gpt-3.5-turbo)"
        
        if ([string]::IsNullOrWhiteSpace($apiKey)) {
            Write-Host "错误：API Key 不能为空！" -ForegroundColor Red
            exit
        }
        
        $env:OPENAI_API_KEY = $apiKey
        if (![string]::IsNullOrWhiteSpace($baseUrl)) {
            $env:LLM_BASE_URL = $baseUrl
        }
        if (![string]::IsNullOrWhiteSpace($model)) {
            $env:LLM_MODEL = $model
        }
        
        Write-Host "`n✓ 自定义配置成功！" -ForegroundColor Green
    }
    
    default {
        Write-Host "无效的选项！" -ForegroundColor Red
        exit
    }
}

Write-Host "`n=====================================" -ForegroundColor Cyan
Write-Host "   下一步操作" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "环境变量已在当前 PowerShell 会话中设置。" -ForegroundColor Yellow
Write-Host ""
Write-Host "请在此 PowerShell 窗口中启动 AI Service：" -ForegroundColor Yellow
Write-Host "  cd ai-service" -ForegroundColor White
Write-Host "  mvn spring-boot:run" -ForegroundColor White
Write-Host ""
Write-Host "或者在 IDE 中配置相同的环境变量后启动服务。" -ForegroundColor Yellow
Write-Host ""
Write-Host "启动成功后，访问前端页面：" -ForegroundColor Yellow
Write-Host "  http://localhost:8080/ai-analysis" -ForegroundColor White
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

$startNow = Read-Host "是否现在启动 AI Service? (y/n)"
if ($startNow -eq "y" -or $startNow -eq "Y") {
    Write-Host "`n正在启动 AI Service..." -ForegroundColor Green
    Set-Location -Path "ai-service"
    mvn spring-boot:run
}
