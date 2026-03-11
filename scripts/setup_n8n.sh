#!/bin/bash
# n8n 工作流配置

echo "配置 n8n 工作流..."

# 创建 n8n 配置目录
mkdir -p ~/.n8n

# 创建启动脚本
cat > /Users/george/.openclaw/workspace/scripts/start_n8n.sh << 'EOF'
#!/bin/bash
# n8n 启动脚本

echo "启动 n8n..."
echo "访问: http://localhost:5678"

# 使用 npx 运行
npx n8n start
EOF

chmod +x /Users/george/.openclaw/workspace/scripts/start_n8n.sh

echo "✅ n8n 配置完成"
echo "启动命令: bash /Users/george/.openclaw/workspace/scripts/start_n8n.sh"
echo ""
echo "建议工作流:"
echo "1. 每日财经资讯收集 → 飞书推送"
echo "2. 股票监控 → 价格提醒"
echo "3. AI 新闻聚合 → 每日摘要"
