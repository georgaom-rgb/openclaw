#!/bin/bash
# 感知系统主调度器
# 每分钟运行一次感知循环

SCRIPT_DIR="/Users/george/.openclaw/workspace/scripts"
LOG_FILE="$HOME/.openclaw/perception/scheduler.log"

echo "$(date): 感知调度器启动" >> "$LOG_FILE"

# 运行各感知模块
bash "$SCRIPT_DIR/browser_monitor.sh" >> "$LOG_FILE" 2>&1
bash "$SCRIPT_DIR/screen_monitor.sh" >> "$LOG_FILE" 2>&1
bash "$SCRIPT_DIR/file_monitor.sh" >> "$LOG_FILE" 2>&1

# 运行分析引擎
bash "$SCRIPT_DIR/perception_engine.sh" >> "$LOG_FILE" 2>&1

# 运行主动代理引擎（阶段三）
bash "$SCRIPT_DIR/proactive_agent.sh" >> "$LOG_FILE" 2>&1

# 执行主动建议
bash "$SCRIPT_DIR/action_executor.sh" >> "$LOG_FILE" 2>&1

# 运行持续进化引擎（阶段四）
bash "$SCRIPT_DIR/feedback_collector.sh" >> "$LOG_FILE" 2>&1
bash "$SCRIPT_DIR/learning_engine.sh" >> "$LOG_FILE" 2>&1

# Tavily 每日资讯收集（早上8点）
HOUR=$(date +%H)
if [ "$HOUR" -eq 8 ]; then
    echo "$(date): 运行 Tavily 资讯收集" >> "$LOG_FILE"
    bash "$SCRIPT_DIR/tavily_daily_news.sh" >> "$LOG_FILE" 2>&1
fi

echo "$(date): 感知循环完成" >> "$LOG_FILE"
