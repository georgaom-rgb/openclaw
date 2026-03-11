#!/bin/bash
# 学习引擎
# 分析反馈，优化策略

PERCEPTION_DIR="$HOME/.openclaw/perception"
FEEDBACK_DIR="$PERCEPTION_DIR/feedback"
MEMORY_DIR="$HOME/.openclaw/workspace/memory/insights"
LOG_FILE="$PERCEPTION_DIR/learning.log"

mkdir -p "$MEMORY_DIR"

echo "$(date): 学习引擎启动" >> "$LOG_FILE"

# 分析检测到的模式
if [ -f "$PERCEPTION_DIR/insights/daily_insights.jsonl" ]; then
    # 统计各类洞察的频率
    INVESTMENT_COUNT=$(grep -c "investment" "$PERCEPTION_DIR/insights/daily_insights.jsonl" || echo 0)
    AI_COUNT=$(grep -c "ai_robot" "$PERCEPTION_DIR/insights/daily_insights.jsonl" || echo 0)
    
    echo "$(date): 投资相关洞察: $INVESTMENT_COUNT" >> "$LOG_FILE"
    echo "$(date): AI相关洞察: $AI_COUNT" >> "$LOG_FILE"
    
    # 将高频洞察写入长期记忆
    if [ "$INVESTMENT_COUNT" -gt 2 ]; then
        echo "## 学习洞察 $(date +%Y-%m-%d)" >> "$MEMORY_DIR/learned_patterns.md"
        echo "- 用户对投资领域有持续兴趣" >> "$MEMORY_DIR/learned_patterns.md"
        echo "- 建议优先级: 高" >> "$MEMORY_DIR/learned_patterns.md"
        echo "" >> "$MEMORY_DIR/learned_patterns.md"
    fi
    
    if [ "$AI_COUNT" -gt 2 ]; then
        echo "## 学习洞察 $(date +%Y-%m-%d)" >> "$MEMORY_DIR/learned_patterns.md"
        echo "- 用户对AI/机器人技术有浓厚兴趣" >> "$MEMORY_DIR/learned_patterns.md"
        echo "- 特别关注 Figure 等具身智能公司" >> "$MEMORY_DIR/learned_patterns.md"
        echo "" >> "$MEMORY_DIR/learned_patterns.md"
    fi
fi

# 记录学习成果
echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"learning_cycle\":1,\"status\":\"optimized\"}]" >> "$FEEDBACK_DIR/learning_state.jsonl"

echo "$(date): 学习引擎完成" >> "$LOG_FILE"
