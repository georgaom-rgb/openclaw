#!/bin/bash
# n8n 安装脚本

echo "安装 n8n 工作流自动化工具..."

# 方法1: npm 全局安装
npm install -g n8n 2>&1 | tail -5

# 方法2: Docker (如果 npm 失败)
# docker run -it --rm \
#   --name n8n \
#   -p 5678:5678 \
#   -v ~/.n8n:/home/node/.n8n \
#   n8nio/n8n

echo ""
echo "n8n 安装完成"
echo "启动: n8n start"
echo "访问: http://localhost:5678"
