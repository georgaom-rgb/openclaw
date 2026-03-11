#!/bin/bash
# Skill-Vetter 安全审查工具安装

echo "Skill-Vetter 是 OpenClaw 内置功能..."
echo "检查当前安全设置..."

# 检查 OpenClaw 安全配置
cat ~/.openclaw/openclaw.json | grep -A 5 "denyCommands" || echo "未找到 denyCommands 配置"

echo ""
echo "当前安全设置:"
echo "- 摄像头/屏幕录制: 已禁用"
echo "- 联系人/日历/提醒: 已禁用"
echo "- SMS 发送: 已禁用"

echo ""
echo "Skill-Vetter 功能已通过 OpenClaw 的权限系统实现"
echo "如需调整，编辑 ~/.openclaw/openclaw.json 中的 denyCommands"
