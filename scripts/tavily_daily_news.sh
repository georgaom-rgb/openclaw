#!/bin/bash
# Tavily 自动化搜索 - 每日资讯收集

API_KEY="${TAVILY_API_KEY:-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}"
SEARCH_DIR="$HOME/.openclaw/workspace/memory/daily_news"

mkdir -p "$SEARCH_DIR"

# 获取当前日期
DATE=$(date +%Y-%m-%d)

echo "=== Tavily 每日资讯收集 ($DATE) ==="

# 定义搜索主题
SEARCH_TOPICS=(
    "A股大盘走势 股市行情"
    "德明利 001309 股票新闻"
    "胜宏科技 300476 股票新闻"
    "海博思创 688411 股票新闻"
    "Figure AI 机器人 最新动态"
    "人形机器人 行业新闻"
    "美联储 利率政策 CPI"
)

# 执行搜索
for topic in "${SEARCH_TOPICS[@]}"; do
    echo ""
    echo "搜索: $topic"
    
    # 构建 JSON
    JSON_PAYLOAD=$(cat <<EOF
{
  "api_key": "$API_KEY",
  "query": "$topic",
  "search_depth": "advanced",
  "include_answer": true,
  "max_results": 3
}
EOF
)
    
    # 执行搜索并保存
    RESULT=$(curl -s -X POST https://api.tavily.com/search \
      -H "Content-Type: application/json" \
      -d "$JSON_PAYLOAD")
    
    # 提取关键信息
    echo "$RESULT" | python3 -c "
import json, sys
data = json.load(sys.stdin)
print(f'答案: {data.get(\"answer\", \"无\")}')
print('相关链接:')
for r in data.get('results', [])[:2]:
    print(f'  - {r[\"title\"]}: {r[\"url\"]}')
" 2>/dev/null || echo "解析失败"
    
    # 保存到文件
    echo "$RESULT" > "$SEARCH_DIR/${DATE}_${topic// /_}.json"
    
    sleep 2  # 避免请求过快
done

echo ""
echo "=== 收集完成 ==="
echo "结果保存至: $SEARCH_DIR/"
