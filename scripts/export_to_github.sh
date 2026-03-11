#!/bin/bash
# 导出 Daniel 数字人配置到 GitHub

echo "=== 导出 Daniel 数字人配置 ==="
echo ""

# 创建导出目录
EXPORT_DIR="/tmp/openclaw-export-$(date +%Y%m%d)"
mkdir -p "$EXPORT_DIR"

# 复制关键文件
echo "复制配置文件..."
cp -r ~/.openclaw/workspace/*.md "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/memory "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/scripts "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/HEARTBEAT.md "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/AGENTS.md "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/IDENTITY.md "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/USER.md "$EXPORT_DIR/" 2>/dev/null
cp -r ~/.openclaw/workspace/TOOLS.md "$EXPORT_DIR/" 2>/dev/null

# 创建 README
cat > "$EXPORT_DIR/README.md" << 'EOF'
# Daniel 数字人配置

这是我的数字助手 Daniel 的配置仓库。

## 目录结构

```
.
├── README.md           # 本文件
├── AGENTS.md           # 代理配置指南
├── HEARTBEAT.md        # 每日任务配置
├── IDENTITY.md         # Daniel 身份定义
├── USER.md             # 用户信息
├── TOOLS.md            # 工具配置
├── MEMORY.md           # 长期记忆
├── memory/             # 记忆文件
│   ├── digital_human_project.md      # 数字人项目
│   ├── digital_human_project_phase2.md  # 阶段二
│   ├── digital_human_project_phase3.md  # 阶段三
│   ├── digital_human_project_phase4.md  # 阶段四
│   ├── daniel_persona.md             # 个性配置
│   ├── ai-agent-tools.md             # AI工具清单
│   ├── feishu-*.md                   # 飞书配置
│   └── ...
└── scripts/            # 自动化脚本
    ├── perception_*.sh     # 感知系统
    ├── proactive_agent.sh  # 主动代理
    ├── learning_engine.sh  # 学习引擎
    ├── tavily_*.sh         # Tavily搜索
    └── ...
```

## 核心能力

### 阶段一：记忆系统 ✅
- 结构化记忆存储
- 事件记忆 (episodic_memory)
- 语义记忆 (semantic_memory)
- 主动回忆机制

### 阶段二：感知系统 ✅
- 屏幕监控 (每60秒截图)
- 文件监控 (Downloads/Desktop/工作目录)
- 浏览器监控
- 感知数据分析

### 阶段三：主动代理 ✅
- 模式识别引擎
- 需求预测器
- 主动执行器
- 用户反馈循环

### 阶段四：持续进化 ✅
- 反馈收集器
- 学习引擎
- 记忆强化
- 个性配置

## 集成的工具

| 工具 | 用途 | 状态 |
|-----|------|------|
| Tavily Search | 实时搜索 | ✅ |
| Obsidian | 知识库 | ✅ |
| n8n | 工作流自动化 | ✅ |
| 飞书 | 消息同步 | ✅ |
| GitHub | 代码/文档管理 | ✅ |

## 持仓股票

- 德明利 (001309) - 800股
- 胜宏科技 (300476) - 1400股
- 海博思创 (688411) - 1200股

## 自动化任务

- **每日 8:00** - 抓取财经资讯
- **每日 15:00-15:30** - 股市收盘检查
- **每分钟** - 感知系统监控

## 更新历史

- 2026-03-11: 初始版本，四大阶段全部完成

---
*由 Daniel 自动维护*
EOF

# 创建压缩包
cd /tmp
tar -czf "openclaw-export-$(date +%Y%m%d).tar.gz" "openclaw-export-$(date +%Y%m%d)"

echo ""
echo "✅ 导出完成!"
echo ""
echo "文件位置:"
echo "  目录: $EXPORT_DIR"
echo "  压缩包: /tmp/openclaw-export-$(date +%Y%m%d).tar.gz"
echo ""
echo "推送到 GitHub:"
echo "  1. cd $EXPORT_DIR"
echo "  2. git init"
echo "  3. git add ."
echo "  4. git commit -m 'Initial commit'"
echo "  5. git remote add origin https://github.com/george/openclaw.git"
echo "  6. git push -u origin main"
