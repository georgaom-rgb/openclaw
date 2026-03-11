#!/bin/bash
# Tavily 配置脚本

echo "配置 Tavily Search..."

# 设置环境变量
export TAVILY_API_KEY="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"

# 添加到 shell 配置文件
SHELL_RC="$HOME/.zshrc"
if [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

# 检查是否已配置
if grep -q "TAVILY_API_KEY" "$SHELL_RC"; then
    echo "TAVILY_API_KEY 已配置"
else
    echo "export TAVILY_API_KEY=\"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\"" >> "$SHELL_RC"
    echo "✅ 已添加到 $SHELL_RC"
fi

# 创建 Tavily 搜索脚本
cat > /Users/george/.openclaw/workspace/scripts/tavily_search.sh << 'SCRIPT'
#!/bin/bash
# Tavily 搜索脚本

QUERY="$1"
API_KEY="${TAVILY_API_KEY:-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}"

if [ -z "$QUERY" ]; then
    echo "用法: tavily_search.sh <搜索关键词>"
    exit 1
fi

echo "搜索: $QUERY"
curl -s "https://api.tavily.com/search" \
  -H "Content-Type: application/json" \
  -d "{
    \"api_key\": \"$API_KEY\",
    \"query\": \"$QUERY\",
    \"search_depth\": \"advanced\",
    \"include_answer\": true,
    \"max_results\": 5
  }" | python3 -m json.tool 2>/dev/null || cat

SCRIPT

chmod +x /Users/george/.openclaw/workspace/scripts/tavily_search.sh

echo "✅ Tavily 配置完成"
echo ""
echo "使用方法:"
echo "  bash /Users/george/.openclaw/workspace/scripts/tavily_search.sh '你的搜索词'"
echo ""
echo "测试:"
bash /Users/george/.openclaw/workspace/scripts/tavily_search.sh "Figure AI 机器人" 2>&1 | head -30
