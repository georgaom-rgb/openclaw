#!/bin/bash
#
# github-setup.sh - GitHub CLI 配置向导
#

echo "🔧 GitHub CLI 配置"
echo ""
echo "这将引导你登录 GitHub 并配置 CLI"
echo ""

# 检查是否已安装
if ! command -v gh &> /dev/null; then
    echo "❌ gh CLI 未安装"
    echo "正在安装..."
    brew install gh
fi

# 检查登录状态
if gh auth status &>/dev/null; then
    echo "✅ 已登录 GitHub"
    gh auth status
else
    echo "📝 需要登录 GitHub"
    echo ""
    echo "请选择登录方式:"
    echo "1. 网页登录 (推荐)"
    echo "2. 使用 Token"
    echo ""
    read -p "选择 (1/2): " CHOICE
    
    if [ "$CHOICE" = "1" ]; then
        gh auth login
    elif [ "$CHOICE" = "2" ]; then
        echo ""
        echo "请前往 https://github.com/settings/tokens 创建 Token"
        echo "需要的权限: repo, workflow, gist"
        echo ""
        read -p "输入 Token: " TOKEN
        echo "$TOKEN" | gh auth login --with-token
    fi
fi

echo ""
echo "✅ GitHub CLI 配置完成"
echo ""
echo "常用命令:"
echo "  gh repo list          - 查看你的仓库"
echo "  gh repo create        - 创建新仓库"
echo "  gh issue list         - 查看 Issues"
echo "  gh pr list            - 查看 Pull Requests"
echo "  gh gist list          - 查看 Gists"
