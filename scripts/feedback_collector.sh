#!/bin/bash
# 反馈收集器
# 收集用户对主动行为的反馈

PERCEPTION_DIR="$HOME/.openclaw/perception"
FEEDBACK_DIR="$PERCEPTION_DIR/feedback"
LOG_FILE="$PERCEPTION_DIR/learning.log"

mkdir -p "$FEEDBACK_DIR"

echo "$(date): 反馈收集器启动" >> "$LOG_FILE"

# 检查已执行的动作
if [ -f "$PERCEPTION_DIR/actions/executed_actions.jsonl" ]; then
    EXECUTED_COUNT=$(wc -l < "$PERCEPTION_DIR/actions/executed_actions.jsonl")
    echo "$(date): 已执行动作数量: $EXECUTED_COUNT" >> "$LOG_FILE"
fi

# 检查用户响应（通过分析新的用户输入）
# 这里简化处理，实际应该分析会话历史

# 记录当前学习状态
echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"learning_cycle\":1,\"status\":\"collecting_feedback\"}]" >> "$FEEDBACK_DIR/learning_state.jsonl"

echo "$(date): 反馈收集完成" >> "$LOG_FILE"
