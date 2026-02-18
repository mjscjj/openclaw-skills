# OpenClaw Skills Repository

## 📦 仓库说明

这个仓库包含了 OpenClaw AI Assistant 的所有技能文件。

## 📁 技能列表

### 1. email-register
使用 163 邮箱注册其他网站的服务，自动处理邮箱验证和验证码。

**功能：**
- 使用 163 邮箱 (`mjscjjb@163.com`) 注册网站
- 自动查收验证邮件
- 自动点击验证链接

**安装：**
```bash
cp email-register.skill ~/.openclaw/skills/
```

### 2. openclaw-config
OpenClaw Gateway 配置管理技能。

**功能：**
- 读取和修改 openclaw.json 配置
- 支持热重载的配置管理
- 包含完整的配置字段参考文档

**参考文档：**
- `references/channels.md` - 通道配置
- `references/agents.md` - 代理配置
- `references/tools.md` - 工具配置
- `references/session.md` - 会话配置
- `references/messages.md` - 消息配置
- `references/gateway.md` - 网关配置
- `references/cron-hooks.md` - 定时任务和 Webhook

**安装：**
```bash
cp openclaw-config.skill ~/.openclaw/skills/
```

### 3. screenshot
macOS 截图技能。

**功能：**
- 调用系统截图工具
- 支持全屏和区域截图

**安装：**
```bash
cp -r screenshot ~/.openclaw/skills/
```

## 🚀 安装所有技能

```bash
# 方法 1: 手动复制
cp *.skill ~/.openclaw/skills/
cp -r screenshot ~/.openclaw/skills/

# 方法 2: 使用 git
cd ~/.openclaw/skills/
git clone https://github.com/mjscjj/openclaw-skills.git
ln -s openclaw-skills/email-register.email-register.skill ./
ln -s openclaw-skills/openclaw-config.openclaw-config.skill ./
ln -s openclaw-skills/screenshot ./
```

## 📝 使用示例

### 使用 email-register 技能

注册新网站时，告诉我：
- "帮我注册 Serper API"
- "用 163 邮箱注册 XXX"

我会自动：
1. 打开注册页面
2. 填写 163 邮箱
3. 登录邮箱查收验证邮件
4. 点击验证链接
5. 告诉你账号信息

### 使用 openclaw-config 技能

修改配置时，告诉我：
- "帮我改一下心跳频率"
- "添加一个模型别名"
- "禁用 browser 工具"

我会自动：
1. 读取当前配置
2. 使用 config.patch 修改
3. 验证修改结果

## 📊 已注册账号

| 网站 | 邮箱 | API Key | 状态 |
|------|------|--------|------|
| Serper API | mjscjjb@163.com | `5bf176315dac7bb9943a3d917b7305a40155b97c` | ✅ 可用 |
| Brave Search | mjscjjb@163.com | - | ⏳ 待信用卡 |
| GitHub | mjscjjb@163.com | - | ✅ 已登录 |

## ⚠️ 安全提示

- **不要公开分享 API Key**
- **定期修改邮箱密码**
- **不要在公开场合分享此仓库**

## 📄 License

MIT License

## 📞 联系

有问题请联系：mjscjjb@163.com

---

**最后更新：** 2026 年 2 月 18 日
