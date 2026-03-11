#!/bin/bash
# Obsidian 安装配置脚本

echo "Obsidian 状态检查..."

# 检查应用
if [ -d "/Applications/Obsidian.app" ]; then
    echo "✅ Obsidian 应用已安装"
else
    echo "❌ Obsidian 应用未安装"
    echo "安装方法:"
    echo "1. 下载: https://obsidian.md/download"
    echo "2. 或使用 Homebrew: brew install --cask obsidian"
fi

# 检查 CLI
if which obsidian-cli > /dev/null; then
    echo "✅ obsidian-cli 已安装"
    obsidian-cli --version
else
    echo "❌ obsidian-cli 未安装"
    echo "安装: brew install obsidian-cli"
fi

# 检查 vault
if [ -d "$HOME/Documents/Obsidian Vault" ] || [ -d "$HOME/Obsidian" ]; then
    echo "✅ 发现 Obsidian Vault"
else
    echo "⚠️ 未找到 Vault，需要创建"
fi

echo ""
echo "配置步骤:"
echo "1. 安装 Obsidian 应用"
echo "2. 创建 Vault"
echo "3. 配置 obsidian-cli: obsidian-cli config set vault <vault-path>"
