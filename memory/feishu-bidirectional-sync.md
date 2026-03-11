# 飞书双向同步配置指南

## 配置时间
2026-03-11 19:58

## OpenClaw 端配置（已完成）
- Webhook URL: `http://你的公网IP或域名:18790/feishu/events`
- 本地端口: 18790
- 路径: `/feishu/events`

## 飞书端配置步骤

### 步骤 1: 获取公网访问
由于 OpenClaw 运行在本地，需要让飞书能访问到 webhook：

**方案 A: 使用 Tailscale/内网穿透**
```bash
# 如果已安装 Tailscale
openclaw gateway configure --tailscale=on
```

**方案 B: 使用 ngrok/花生壳**
```bash
# 安装 ngrok
brew install ngrok

# 启动隧道
ngrok http 18790

# 获取公网 URL (如 https://xxx.ngrok.io)
# 飞书 webhook URL: https://xxx.ngrok.io/feishu/events
```

**方案 C: 使用云服务器反向代理**
如果有云服务器，可以配置 Nginx 反向代理到本地。

### 步骤 2: 配置飞书应用

1. 打开飞书开发者平台: https://open.feishu.cn/app
2. 找到已创建的应用（App ID: cli_a926e24a87789cb1）
3. 进入"事件订阅"配置
4. 设置请求网址: `https://你的公网地址/feishu/events`
5. 订阅以下事件：
   - `im.message.receive_v1` (接收消息)
   - `im.chat.member.user.added_v1` (被添加到群组)

### 步骤 3: 配置权限
在飞书应用后台，添加以下权限：
- `im:chat:readonly` (读取群组信息)
- `im:message:send` (发送消息)
- `im:message.group_msg` (接收群组消息)

### 步骤 4: 发布应用
1. 创建版本
2. 申请发布
3. 将应用添加到需要同步的群组

## 测试同步
配置完成后，在飞书群组发送消息，应该能在 OpenClaw 日志中看到：
```bash
openclaw logs --follow | grep feishu
```

## 下一步
请选择一个公网访问方案，我帮你配置。
