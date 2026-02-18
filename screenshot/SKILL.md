---
name: screenshot
description: Capture screenshots on macOS using built-in screencapture command.
---

# Screenshot Skill

## macOS 截图方法

### 方法 1: 命令行（推荐）

```bash
# 全屏截图到桌面
screencapture ~/Desktop/screenshot_$(date +%Y%m%d_%H%M%S).png

# 静默截图（无相机声音）
screencapture -x ~/Desktop/screenshot.png

# 交互式选择区域
screencapture -i ~/Desktop/screenshot.png

# 截取指定窗口
screencapture -l$(osascript -e 'tell app "Safari" to id of window 1') ~/Desktop/safari.png

# 延迟 5 秒截图
screencapture -T 5 ~/Desktop/screenshot.png
```

### 方法 2: 快捷键

| 快捷键 | 功能 |
|--------|------|
| **Command + Shift + 3** | 全屏截图到桌面 |
| **Command + Shift + 4** | 选择区域截图 |
| **Command + Shift + 5** | 截图工具（录屏 + 截图选项） |
| **Command + Shift + 6** | Touch Bar 截图 |

### 方法 3: 预览 App

1. 打开 **预览 (Preview)**
2. 文件 → 拍摄屏幕 → 选择全屏/区域/窗口

## 在 OpenClaw 中使用

由于系统权限限制，截图需要在你的终端直接运行。你可以说：

> "帮我生成截图命令"

我会给你可以直接粘贴到终端的命令。

## 截图保存位置

默认保存到桌面，文件名格式：`screenshot_YYYY-MM-DD at HH.MM.SS.png`

修改保存位置：
```bash
screencapture -x /path/to/your/folder/screenshot.png
```
