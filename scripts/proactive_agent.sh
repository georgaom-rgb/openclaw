#!/bin/bash
# 主动代理引擎
# 分析感知数据，生成主动建议并执行

PERCEPTION_DIR="$HOME/.openclaw/perception"
INSIGHTS_DIR="$PERCEPTION_DIR/insights"
ACTIONS_DIR="$PERCEPTION_DIR/actions"
LOG_FILE="$PERCEPTION_DIR/proactive.log"

mkdir -p "$ACTIONS_DIR"

echo "$(date): 主动代理引擎启动" >> "$LOG_FILE"

# 1. 分析最近截图模式
LATEST_SCREENSHOT=$(ls -t "$PERCEPTION_DIR/screen"/screenshot_*.png 2>/dev/null | head -1)
if [ -n "$LATEST_SCREENSHOT" ]; then
    SCREENSHOT_TIME=$(stat -f %m "$LATEST_SCREENSHOT")
    CURRENT_TIME=$(date +%s)
    TIME_DIFF=$((CURRENT_TIME - SCREENSHOT_TIME))
    
    # 如果最近有截图活动
    if [ $TIME_DIFF -lt 300 ]; then  # 5分钟内
        echo "$(date): 检测到近期屏幕活动" >> "$LOG_FILE"
        
        # 根据时间推断活动类型
        HOUR=$(date +%H)
        if [ $HOUR -ge 9 ] && [ $HOUR -lt 15 ]; then
            ACTIVITY_TYPE="trading_hours"
            echo "$(date): 交易时段活动" >> "$LOG_FILE"
        elif [ $HOUR -ge 20 ] || [ $HOUR -lt 6 ]; then
            ACTIVITY_TYPE="evening_research"
            echo "$(date): 晚间研究活动" >> "$LOG_FILE"
        fi
    fi
fi

# 2. 分析文件活动模式
if [ -f "$PERCEPTION_DIR/files/recent_files.log" ]; then
    # 检查投资相关文件
    if grep -qi "stock\|finance\|trade\|投资\|股票" "$PERCEPTION_DIR/files/recent_files.log"; then
        echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"trigger\":\"investment_files\",\"action\":\"prepare_stock_news\",\"confidence\":0.8}]" >> "$ACTIONS_DIR/suggested_actions.jsonl"
        echo "$(date): 建议准备股票资讯" >> "$LOG_FILE"
    fi
    
    # 检查 AI/机器人相关文件
    if grep -qi "ai\|robot\|figure\|gpt\|llm" "$PERCEPTION_DIR/files/recent_files.log"; then
        echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"trigger\":\"ai_research\",\"action\":\"research_ai_trends\",\"confidence\":0.7}]" >> "$ACTIONS_DIR/suggested_actions.jsonl"
        echo "$(date): 建议研究 AI 趋势" >> "$LOG_FILE"
    fi
fi

# 3. 基于时间的主动建议
HOUR=$(date +%H)
MINUTE=$(date +%M)

# 早上 8:00 - 财经资讯
if [ $HOUR -eq 8 ] && [ $MINUTE -lt 10 ]; then
    echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"trigger\":\"time_morning\",\"action\":\"send_morning_finance\",\"confidence\":0.9}]" >> "$ACTIONS_DIR/suggested_actions.jsonl"
    echo "$(date): 建议发送早间财经" >> "$LOG_FILE"
fi

# 下午 15:00-15:30 - 股市收盘
if [ $HOUR -eq 15 ] && [ $MINUTE -lt 30 ]; then
    echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"trigger\":\"market_close\",\"action\":\"check_stock_portfolio\",\"confidence\":0.9}]" >> "$ACTIONS_DIR/suggested_actions.jsonl"
    echo "$(date): 建议检查持仓" >> "$LOG_FILE"
fi

echo "$(date): 主动代理循环完成" >> "$LOG_FILE"
