# TOOLS.md - 扩展能力配置

## ✅ 已配置完成

### 系统级工具
- [x] **文件系统** - 读写、创建、删除文件
- [x] **命令执行** - shell 命令、脚本运行
- [x] **定时任务** - cron、心跳检测
- [x] **浏览器控制** - Chrome/Chromium 自动化

### 苹果生态
- [x] **Apple Notes** (`memo`) - 创建、查看、编辑备忘录
- [x] **Apple Reminders** (`remindctl`) - 管理提醒事项
- [x] **Things 3** (`things`) - 任务管理
- [x] **iMessage** (`imsg`) - 发送/查看消息

### 通信工具
- [x] **邮件** (`himalaya`) - IMAP/SMTP 邮件管理
- [x] **飞书** - 已配置，可收发消息
- [x] **GitHub** (`gh`) - issues、PR、代码操作

### 语音/AI
- [x] **语音合成** (`sag`) - ElevenLabs TTS
- [x] **语音转录** (`whisper`) - OpenAI Whisper 本地转录

### 开发工具
- [x] **GitHub CLI** - 代码仓库管理
- [x] **Python** - 数据分析、自动化脚本
- [x] **SQLite** - 本地数据库

### 其他
- [x] **1Password** (`op`) - 密码管理（需授权）
- [x] **Google** (`gog`) - Gmail、Calendar、Drive
- [x] **天气** (`weather`) - 天气查询

---

## ⚠️ 需要额外配置

### 1. 邮件 (Himalaya)
需要配置邮件账户：
```bash
himalaya configure
```

### 2. Google (gog)
需要授权：
```bash
gog auth login
```

### 3. 1Password
需要登录：
```bash
op signin
```

### 4. GitHub
需要认证：
```bash
gh auth login
```

---

## 🎯 可用场景

### 日常自动化
- ✅ 每天早上8点自动发财经资讯
- ✅ 股票收盘后自动发送持仓报告
- ✅ 定时检查邮件并摘要
- ✅ 语音转文字记录想法

### 生产力
- ✅ 自动整理下载文件夹
- ✅ 批量重命名文件
- ✅ 生成日报/周报
- ✅ 自动备份重要文件

### 信息获取
- ✅ 抓取网页数据
- ✅ 监控网站变化
- ✅ 查询天气、股票、新闻
- ✅ 搜索并总结信息

### 通信
- ✅ 发送飞书消息
- ✅ 发送邮件
- ✅ 发送 iMessage
- ✅ 语音播报（TTS）

---

## 🚀 待配置（可选）

| 工具 | 用途 | 状态 |
|------|------|------|
| Obsidian | 笔记管理 | 未安装 |
| Spotify | 音乐控制 | 未配置 |
| Sonos | 音响控制 | 未配置 |
| Hue | 灯光控制 | 未配置 |
| 摄像头 | 监控 | 未配置 |

---

## 🔐 安全边界

**我可以做的：**
- 读写你授权的文件和目录
- 运行非管理员命令
- 访问公开网络资源
- 发送消息到已配置的渠道

**我不能做的：**
- 输入密码（除非你用 1Password 授权）
- 访问钥匙串
- 修改系统关键设置
- 未经同意的敏感操作

---

## 💡 使用示例

```bash
# 备忘录
memo add "记得买牛奶"

# 提醒事项
remindctl add "明天开会" --due tomorrow

# Things 任务
things add "完成报告" --list "工作"

# 发送 iMessage
imsg send "13800138000" "测试消息"

# 语音播报
sag "你好，这是测试"

# 转录音频
whisper audio.mp3
```

---

*配置时间: 2026-03-10*
