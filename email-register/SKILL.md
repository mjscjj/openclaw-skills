---
name: email-register
description: Use 163.com (NetEase) email to register accounts on other websites. Handles email verification, captcha solving, and confirmation code retrieval.
---

# 网易邮箱注册助手

使用 163 邮箱 (`mjscjjb@163.com`) 注册其他网站的服务，自动处理邮箱验证和验证码。

## 账号信息

**163 邮箱账号：** `mjscjjb@163.com`  
**邮箱密码：** `@Bb3236375`

> ⚠️ **安全提示：** 此密码用于网易 163 邮箱登录，以及通过邮箱验证码注册其他网站。请妥善保管。

---

## ✅ 已注册账号汇总

| 网站 | 邮箱 | 密码 | API Key | 状态 |
|------|------|------|--------|------|
| **Serper API** | mjscjjb@163.com | SerperAPI2026! | `5bf176315dac7bb9943a3d917b7305a40155b97c` | ✅ 可用 |
| Brave Search API | mjscjjb@163.com | BraveAPI2026! | - | ⏳ 待信用卡 |
| GitHub | mjscjjb@163.com | b3236375 | - | ✅ 已登录 |

---

## Serper API 使用指南

### 账号信息
- **网站**: https://serper.dev
- **邮箱**: `mjscjjb@163.com`
- **密码**: `SerperAPI2026!`
- **API Key**: `5bf176315dac7bb9943a3d917b7305a40155b97c`
- **免费额度**: 2,500 次查询/月
- **Dashboard**: https://serper.dev/dashboard

### API 端点
- **Search**: `https://google.serper.dev/search`
- **Images**: `https://google.serper.dev/images`
- **News**: `https://google.serper.dev/news`
- **Places**: `https://google.serper.dev/places`
- **Videos**: `https://google.serper.dev/videos`
- **Shopping**: `https://google.serper.dev/shopping`
- **Scholar**: `https://google.serper.dev/scholar`
- **Patents**: `https://google.serper.dev/patents`
- **Autocomplete**: `https://google.serper.dev/autocomplete`

### cURL 示例
```bash
curl -X POST https://google.serper.dev/search \
  -H 'X-API-KEY: 5bf176315dac7bb9943a3d917b7305a40155b97c' \
  -H 'Content-Type: application/json' \
  -d '{"q": "your search query"}'
```

### Python 示例
```python
import requests

url = "https://google.serper.dev/search"
headers = {
    'X-API-KEY': '5bf176315dac7bb9943a3d917b7305a40155b97c',
    'Content-Type': 'application/json'
}
payload = '{"q": "your search query"}'

response = requests.post(url, headers=headers, data=payload)
print(response.json())
```

### Node.js 示例
```javascript
const axios = require('axios');

let data = JSON.stringify({
  "q": "your search query"
});

let config = {
  method: 'post',
  url: 'https://google.serper.dev/search',
  headers: {
    'X-API-KEY': '5bf176315dac7bb9943a3d917b7305a40155b97c',
    'Content-Type': 'application/json'
  },
  data: data
};

const response = await axios.request(config);
console.log(response.data);
```

---

## 标准注册流程

### 步骤 1：打开目标网站注册页面

```bash
# 示例：Serper API 注册
open https://serper.dev/signup
```

### 步骤 2：填写注册表单

典型表单字段：

| 字段 | 填写内容 |
|------|---------|
| Name | `Jie` |
| Email | `mjscjjb@163.com` |
| Password | 设置新密码（如 `SerperAPI2026!`） |

### 步骤 3：提交注册

点击注册按钮后，网站会发送验证邮件到 163 邮箱。

### 步骤 4：登录 163 邮箱查收验证邮件

```bash
# 打开 163 邮箱
open https://mail.163.com

# 登录
账号：mjscjjb@163.com
密码：@Bb3236375
```

### 步骤 5：找到验证邮件

在收件箱中查找：
- 标题包含 "Verify"、"确认"、"验证" 等关键词
- 发件人为目标网站

### 步骤 6：点击验证链接或复制验证码

- **链接验证**：直接点击邮件中的验证链接
- **验证码**：复制 6 位数字验证码，粘贴到目标网站

### 步骤 7：完成注册

验证成功后，注册完成！登录后台获取 API Key。

---

## 常见网站注册要点

### 需要信用卡的网站

某些网站（如 Brave Search API）需要绑定信用卡，即使是免费套餐：

**处理方式：**
- 如果有信用卡，可以绑定
- 如果没有，寻找替代方案（如 Serper - 不需要信用卡）

### 需要手机验证的网站

**处理方式：**
- 使用手机号 `17710861360` 或 `8333596912`
- 接收短信验证码

### 需要公司邮箱的网站

**处理方式：**
- 使用 163 邮箱一般可以通过
- 如果被拒绝，考虑使用 Gmail 或其他服务

---

## 邮箱管理技巧

### 快速登录 163 邮箱

**URL:** https://mail.163.com

**登录信息：**
- 账号：`mjscjjb@163.com`
- 密码：`@Bb3236375`

### 搜索验证邮件

在邮箱搜索框输入：
- `verify` - 英文验证邮件
- `验证` - 中文验证邮件
- `确认` - 确认类邮件
- 网站名称（如 `serper`, `brave`）

### 清理验证邮件

注册完成后，可以：
- 移动到"订阅邮件"文件夹
- 或者打标签归档

---

## 安全注意事项

### 密码管理

**原则：**
- 不同网站使用不同密码
- 密码格式：`网站名 + 年份 + 特殊字符`
- 示例：`SerperAPI2026!`, `BraveAPI2026!`, `GitHub2026@`

### 邮箱安全

**注意事项：**
- 不要在不可信的网站使用主邮箱
- 定期修改 163 邮箱密码
- 启用两步验证（如果支持）

### API Key 安全

**注意事项：**
- 不要将 API Key 提交到公开代码库
- 使用环境变量存储：`export SERPER_API_KEY="your_key"`
- 定期轮换 API Key

---

## 故障排查

### 问题 1：收不到验证邮件

**可能原因：**
- 邮件被归类为垃圾邮件
- 邮箱已满
- 网站发送延迟

**解决方法：**
1. 检查垃圾邮件文件夹
2. 清理邮箱空间
3. 等待 5-10 分钟
4. 点击"重新发送验证邮件"

### 问题 2：验证链接失效

**可能原因：**
- 链接已过期
- 链接已使用过

**解决方法：**
1. 请求重新发送验证邮件
2. 使用最新邮件中的链接

### 问题 3：注册失败

**可能原因：**
- 邮箱已被注册
- 密码不符合要求
- 表单填写不完整

**解决方法：**
1. 尝试使用"忘记密码"功能
2. 检查密码要求（长度、特殊字符等）
3. 确保所有必填字段都填写

---

## 快速参考卡片

```
╔═══════════════════════════════════════════════════════════════╗
║                    网易邮箱注册快速指南                        ║
╠═══════════════════════════════════════════════════════════════╣
║                                                               ║
║  邮箱账号：mjscjjb@163.com                                    ║
║  邮箱密码：@Bb3236375                                         ║
║                                                               ║
║  注册流程：                                                    ║
║  1. 打开目标网站注册页                                         ║
║  2. 填写邮箱 mjscjjb@163.com                                  ║
║  3. 设置网站密码（记录！）                                     ║
║  4. 提交注册                                                   ║
║  5. 登录 mail.163.com 查收验证邮件                              ║
║  6. 点击验证链接或输入验证码                                   ║
║  7. 完成注册！                                                 ║
║                                                               ║
║  常用密码格式：网站名 + 年份 + 特殊字符                         ║
║  示例：SerperAPI2026!, BraveAPI2026!                          ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝
```

---

## 更新日志

| 日期 | 更新内容 |
|------|---------|
| 2026-02-18 | 初始版本，包含 Serper API 注册流程 |
| 2026-02-18 | 更新：添加 Serper API Key `5bf17631...` |

---

**文档版本：** v1.1  
**最后更新：** 2026 年 2 月 18 日
