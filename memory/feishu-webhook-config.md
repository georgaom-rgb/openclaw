# 飞书 Webhook 配置

## ngrok 已启动 ✅
- 公网 URL: https://knaggier-delcie-lyrate.ngrok-free.dev
- 本地转发: http://localhost:18790

## 飞书端配置步骤

### 1. 打开飞书开发者平台
访问: https://open.feishu.cn/app/cli_a926e24a87789cb1

### 2. 配置事件订阅
进入: 开发配置 → 事件订阅

设置请求网址:
```
https://knaggier-delcie-lyrate.ngrok-free.dev/feishu/events
```

### 3. 添加订阅事件
点击"添加事件"，订阅以下事件：
- ✅ `im.message.receive_v1` (接收消息)
- ✅ `im.message.message_read_v1` (消息已读)

### 4. 配置权限
进入: 开发配置 → 权限管理

添加以下权限：
- ✅ `im:chat:readonly` - 读取群组信息
- ✅ `im:message:send` - 发送消息
- ✅ `im:message.group_msg` - 接收群组消息
- ✅ `im:message.p2p_msg` - 接收单聊消息

### 5. 发布应用
1. 点击"版本管理与发布"
2. 创建新版本
3. 申请发布

### 6. 添加到群组
将机器人添加到需要同步的飞书群组

## 测试
配置完成后，在飞书群组发送一条消息，我应该能收到。

## 注意
- ngrok 免费版每次重启 URL 会变，需要更新配置
- 可以考虑升级到 ngrok 付费版获取固定域名
