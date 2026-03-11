# Obsidian 配置指南

## 安装状态
✅ Obsidian 应用已安装
⏳ 需要首次启动配置

## 配置步骤

### 1. 打开 Obsidian 应用
双击打开 /Applications/Obsidian.app

### 2. 创建 Vault
- 选择 "Create new vault"
- Vault 名称: `Daniel`
- 位置: `~/Documents/Obsidian Vault`

### 3. 安装插件（可选）
推荐插件:
- **Dataview** - 数据查询
- **Templater** - 模板
- **Git** - 版本控制

### 4. 配置 obsidian-cli
打开终端运行:
```bash
# 查看帮助
obsidian-cli --help

# 配置 vault 路径
obsidian-cli config set vault.path "$HOME/Documents/Obsidian Vault"
```

### 5. 与 OpenClaw 集成
创建笔记目录:
```
~/Documents/Obsidian Vault/
├── 📥 Inbox/           # 快速收集
├── 📊 Investment/      # 投资笔记
├── 🤖 AI-Research/     # AI研究
├── 💡 Ideas/           # 想法
├── 📅 Daily/           # 每日笔记
└── 🗃️ Archive/        # 归档
```

## 使用方法

### 从 OpenClaw 创建笔记
```bash
obsidian-cli create "笔记标题" --content "笔记内容"
```

### 读取 Obsidian 笔记
笔记存储在:
`~/Documents/Obsidian Vault/`

可以直接用文件系统工具读取。

## 下一步
打开 Obsidian 应用完成首次设置，然后告诉我，我帮你创建初始笔记结构。
