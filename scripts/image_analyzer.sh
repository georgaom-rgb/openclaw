#!/bin/bash
# 图片分析模块 - 使用 Moonshot API
# 保存到感知系统目录

PERCEPTION_DIR="$HOME/.openclaw/perception"
IMAGE_DIR="$PERCEPTION_DIR/screen"
ANALYSIS_DIR="$PERCEPTION_DIR/analysis"
API_KEY="sk-I86DDZXipBbI6H6AelFQ1l9Iu9Mccu0x3KqQEXNMHvc4krE0"

mkdir -p "$ANALYSIS_DIR"

# 获取最新的截图
LATEST_IMAGE=$(ls -t "$IMAGE_DIR"/screenshot_*.png 2>/dev/null | head -1)

if [ -z "$LATEST_IMAGE" ]; then
    echo "没有找到截图"
    exit 1
fi

echo "分析图片: $(basename "$LATEST_IMAGE")"

# 转换为 base64（限制大小，API 有上限）
# 先压缩图片
TEMP_JPG="/tmp/analyze_temp_$$.jpg"
sips -s format jpeg -s formatOptions 70 "$LATEST_IMAGE" --out "$TEMP_JPG" 2>/dev/null

if [ ! -f "$TEMP_JPG" ]; then
    echo "图片压缩失败"
    exit 1
fi

IMAGE_BASE64=$(base64 -i "$TEMP_JPG" | tr -d '\n')
rm -f "$TEMP_JPG"

# 保存分析请求记录
echo "[{\"timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"image\":\"$(basename "$LATEST_IMAGE")\",\"status\":\"analyzing\"}]" >> "$ANALYSIS_DIR/analysis_log.jsonl"

echo "图片已准备，base64 长度: ${#IMAGE_BASE64}"
echo "请使用外部工具调用 Moonshot API 分析"
