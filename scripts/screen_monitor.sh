#!/bin/bash
# 屏幕监控模块
# 定时截图并分析屏幕内容

SCREEN_DIR="$HOME/.openclaw/perception/screen"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "📸 屏幕监控启动..."

# 使用 macOS screencapture 截图（使用完整路径）
# 保存到感知目录
/usr/sbin/screencapture -x "$SCREEN_DIR/screenshot_$TIMESTAMP.png" 2>/dev/null

if [ -f "$SCREEN_DIR/screenshot_$TIMESTAMP.png" ]; then
    echo "✅ 截图保存: screenshot_$TIMESTAMP.png"
    
    # 记录事件
    echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"event\":\"screenshot\",\"file\":\"screenshot_$TIMESTAMP.png\"}]" >> "$SCREEN_DIR/screen_log.jsonl"
else
    echo "⚠️ 截图失败，可能需要屏幕录制权限"
fi

# 保留最近 100 张截图，删除旧的
ls -t "$SCREEN_DIR"/screenshot_*.png 2>/dev/null | tail -n +101 | xargs -r rm

echo "📊 当前截图数量: $(ls -1 "$SCREEN_DIR"/screenshot_*.png 2>/dev/null | wc -l)"
