#!/bin/bash
# 文件监控模块
# 监控关键目录的变化

FILES_DIR="$HOME/.openclaw/perception/files"
WATCH_DIRS=(
    "$HOME/Downloads"
    "$HOME/Desktop"
    "$HOME/.openclaw/workspace"
)

echo "📁 文件监控启动..."
echo "监控目录:"
for dir in "${WATCH_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "  ✅ $dir"
        # 记录当前文件状态
        find "$dir" -type f -mtime -1 -exec ls -la {} \; 2>/dev/null | head -20 >> "$FILES_DIR/recent_files.log"
    else
        echo "  ⚠️ $dir (不存在)"
    fi
done

# 记录事件
echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"event\":\"file_scan\",\"watched_dirs\":$(printf '%s\n' "${WATCH_DIRS[@]}" | jq -R . | jq -s .)}]" >> "$FILES_DIR/file_log.jsonl"

echo "✅ 文件监控已激活"
