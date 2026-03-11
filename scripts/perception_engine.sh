#!/bin/bash
# 感知-响应引擎
# 分析感知数据，生成主动建议

PERCEPTION_DIR="$HOME/.openclaw/perception"
INSIGHTS_DIR="$PERCEPTION_DIR/insights"

echo "🧠 感知-响应引擎启动..."

# 分析浏览器活动
if [ -f "$PERCEPTION_DIR/browser/activity_log.jsonl" ]; then
    BROWSER_EVENTS=$(wc -l < "$PERCEPTION_DIR/browser/activity_log.jsonl")
    echo "  📊 浏览器事件: $BROWSER_EVENTS"
fi

# 分析屏幕截图
if [ -d "$PERCEPTION_DIR/screen" ]; then
    SCREENSHOTS=$(ls -1 "$PERCEPTION_DIR/screen"/screenshot_*.png 2>/dev/null | wc -l)
    echo "  📸 屏幕截图: $SCREENSHOTS"
fi

# 分析文件变化
if [ -f "$PERCEPTION_DIR/files/recent_files.log" ]; then
    NEW_FILES=$(wc -l < "$PERCEPTION_DIR/files/recent_files.log")
    echo "  📁 新文件: $NEW_FILES"
fi

# 生成洞察
echo ""
echo "💡 生成洞察..."

# 示例：检测投资相关活动
if grep -q "finance\|stock\|invest" "$PERCEPTION_DIR/files/recent_files.log" 2>/dev/null; then
    echo "  🔍 检测到投资相关文件活动"
    echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"insight\":\"investment_activity_detected\",\"confidence\":0.7,\"suggested_action\":\"fetch_latest_stock_news\"}]" >> "$INSIGHTS_DIR/daily_insights.jsonl"
fi

# 示例：检测 Figure/机器人相关内容
if grep -qi "figure\|robot\|ai" "$PERCEPTION_DIR/files/recent_files.log" 2>/dev/null; then
    echo "  🔍 检测到 AI/机器人相关内容"
    echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"insight\":\"ai_robot_interest\",\"confidence\":0.8,\"suggested_action\":\"research_embodied_ai\"}]" >> "$INSIGHTS_DIR/daily_insights.jsonl"
fi

echo ""
echo "✅ 感知-响应循环完成"
echo "📁 洞察保存至: $INSIGHTS_DIR/"
