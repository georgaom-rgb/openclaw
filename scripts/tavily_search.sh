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

