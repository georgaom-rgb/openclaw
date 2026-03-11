#!/bin/bash
#
# wechat-voice.sh - 解析语音指令并发送微信消息
# 用法: ./wechat-voice.sh "给张三发消息说晚上一起吃饭"
#

INPUT="$1"

if [ -z "$INPUT" ]; then
    echo "用法: $0 \"给[联系人]发消息说[内容]\""
    exit 1
fi

# 解析指令
# 支持格式:
# - 给张三发消息说晚上吃饭
# - 给李四发微信说你好
# - 发信息给王五内容是明天见
# - 告诉赵六我到了

CONTACT=""
MESSAGE=""

# 尝试匹配 "给[联系人]发消息说[内容]"
if [[ "$INPUT" =~ 给(.+)(发消息|发信息|发微信)说(.+) ]]; then
    CONTACT="${BASH_REMATCH[1]}"
    MESSAGE="${BASH_REMATCH[3]}"
# 尝试匹配 "给[联系人]说[内容]"
elif [[ "$INPUT" =~ 给(.+)说(.+) ]]; then
    CONTACT="${BASH_REMATCH[1]}"
    MESSAGE="${BASH_REMATCH[2]}"
# 尝试匹配 "告诉[联系人][内容]"
elif [[ "$INPUT" =~ 告诉(.+)(我|你)?(.+) ]]; then
    CONTACT="${BASH_REMATCH[1]}"
    MESSAGE="${BASH_REMATCH[3]}"
# 尝试匹配 "发信息给[联系人]内容是[内容]"
elif [[ "$INPUT" =~ 发(消息|信息)给(.+)内容(是)?(.+) ]]; then
    CONTACT="${BASH_REMATCH[2]}"
    MESSAGE="${BASH_REMATCH[4]}"
fi

# 清理联系人名称（去除空格）
CONTACT=$(echo "$CONTACT" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

if [ -z "$CONTACT" ] || [ -z "$MESSAGE" ]; then
    echo "❌ 无法解析指令"
    echo "支持的格式:"
    echo "  - 给张三发消息说晚上吃饭"
    echo "  - 给李四说你好"
    echo "  - 告诉王五我到了"
    echo "  - 发信息给赵六内容是明天见"
    exit 1
fi

echo "📱 联系人: $CONTACT"
echo "💬 消息: $MESSAGE"
echo ""

# 确认后发送
read -p "确认发送? (y/n): " CONFIRM
if [ "$CONFIRM" = "y" ] || [ "$CONFIRM" = "Y" ]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    "$SCRIPT_DIR/wechat-send.sh" "$CONTACT" "$MESSAGE"
else
    echo "已取消"
fi
