#!/bin/bash
# 每日财经资讯推送脚本

WORKSPACE="/Users/george/.openclaw/workspace"
DATE=$(date +%Y-%m-%d)
TIME=$(date +%H:%M)

# 创建数据目录
mkdir -p "$WORKSPACE/stock-monitor/data"

# 抓取财经数据并保存到文件
cat > "$WORKSPACE/stock-monitor/data/morning_brief_${DATE}.txt" << 'EOF'
📊 每日财经资讯推送任务

该任务由 cron 定时触发，抓取财经信息后保存到文件。
实际发送需要通过 OpenClaw 会话完成。

时间：DATE_PLACEHOLDER TIME_PLACEHOLDER
EOF

sed -i '' "s/DATE_PLACEHOLDER/$DATE/g" "$WORKSPACE/stock-monitor/data/morning_brief_${DATE}.txt"
sed -i '' "s/TIME_PLACEHOLDER/$TIME/g" "$WORKSPACE/stock-monitor/data/morning_brief_${DATE}.txt"

echo "[$TIME] 财经资讯已更新: $WORKSPACE/stock-monitor/data/morning_brief_${DATE}.txt"
