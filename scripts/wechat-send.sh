#!/bin/bash
#
# wechat-send.sh - 通过 AppleScript 发送微信消息
# 用法: ./wechat-send.sh "联系人名称" "消息内容"
#

CONTACT="$1"
MESSAGE="$2"

if [ -z "$CONTACT" ] || [ -z "$MESSAGE" ]; then
    echo "用法: $0 \"联系人名称\" \"消息内容\""
    exit 1
fi

osascript <<EOF
tell application "WeChat"
    activate
    delay 0.5
end tell

tell application "System Events"
    tell process "WeChat"
        -- 点击搜索框 (Cmd+F)
        keystroke "f" using command down
        delay 0.3
        
        -- 输入联系人名称
        keystroke "$CONTACT"
        delay 0.5
        
        -- 按回车选择第一个结果
        key code 36
        delay 0.3
        
        -- 输入消息内容
        keystroke "$MESSAGE"
        delay 0.2
        
        -- 发送 (回车)
        key code 36
    end tell
end tell
EOF

echo "消息已发送给: $CONTACT"
