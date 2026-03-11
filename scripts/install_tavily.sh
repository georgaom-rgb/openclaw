#!/bin/bash
# Tavily Search 安装脚本

echo "安装 Tavily Search..."

# 方法1: 使用 pip 安装 Python SDK
pip3 install tavily-python --user 2>/dev/null || pip3 install tavily-python --break-system-packages 2>/dev/null || echo "pip 安装失败"

# 方法2: 使用 npm 安装 CLI (如果有)
npm install -g @tavily/cli 2>/dev/null || echo "npm 包不可用"

echo "Tavily 安装完成"
echo ""
echo "下一步:"
echo "1. 访问 https://tavily.com 注册获取 API Key"
echo "2. 配置到 OpenClaw: openclaw configure --section web"
echo "3. 或使用环境变量: export TAVILY_API_KEY=your_key"
