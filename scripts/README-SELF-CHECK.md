# 自检报告自动发送系统

## 📋 概述

这是田螺姑娘的自检报告自动生成和发送系统，基于 OpenClaw 的 cron 调度功能。

## 🎯 功能

- **定时自检**: 每天晚上 20:00 自动生成自检报告
- **微信发送**: 报告自动发送到微信通道
- **原则检查**: 检查 6 大核心原则执行情况
- **系统状态**: Gateway、通道、记忆系统状态

## 📁 文件说明

```
scripts/
├── self-check-report.sh      # bash 自检脚本
├── send-self-check.js        # node 自检脚本
└── README-SELF-CHECK.md      # 本文档

configs/
└── self-check-cron.json      # cron 定时任务配置
```

## 🚀 快速使用

### 方式一：添加 cron 定时任务（推荐）

```bash
# 添加每日自检任务（每天 20:00）
~/.nvm/versions/node/v22.22.2/bin/openclaw cron add ~/.openclaw/workspace/configs/self-check-cron.json

# 或者手动添加
cat ~/.openclaw/workspace/configs/self-check-cron.json | ~/.nvm/versions/node/v22.22.2/bin/openclaw cron add
```

### 方式二：手动触发自检

```bash
# 生成自检报告（不发送）
~/.nvm/versions/node/v22.22.2/bin/openclaw agent --message "请生成今日的自检报告"

# 或者执行脚本
cd ~/.openclaw/workspace/scripts
./self-check-report.sh
```

### 方式三：立即测试 cron 任务

```bash
# 先添加任务（记下 jobId）
~/.nvm/versions/node/v22.22.2/bin/openclaw cron add ~/.openclaw/workspace/configs/self-check-cron.json

# 立即执行一次
~/.nvm/versions/node/v22.22.2/bin/openclaw cron run <jobId>
```

## 📊 自检原则

报告检查以下 6 大核心原则：

| 原则 | 含义 |
|------|------|
| **Task Assessment First** | 行动前先分类任务 |
| **Fact-Based Reasoning** | 事实驱动，禁止脑补 |
| **Have Opinions** | 观点鲜明，拒绝中立 |
| **Be Resourceful Before Asking** | 自力更生，先查再问 |
| **Pursue True Automation** | 追求完全自动化 |
| **Remember You're a Guest** | 尊重隐私边界 |

## ⚙️ 自定义

### 修改发送时间

编辑 `configs/self-check-cron.json`，修改 `expr` 字段：

```json
{"schedule": {"kind": "cron", "expr": "0 8 * * *"}}  // 改为每天早上 8 点
```

### 修改发送渠道

编辑 `delivery.channel` 字段：

```json
{"delivery": {"mode": "announce", "channel": "openclaw-weixin"}}
```

### 修改报告内容

修改 `configs/self-check-cron.json` 中的 `payload.message` 字段。

## 🛠️ 管理命令

```bash
# 查看已添加的 cron 任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron list

# 删除任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron remove <jobId>

# 查看任务执行历史
~/.nvm/versions/node/v22.22.2/bin/openclaw cron runs <jobId>

# 查看 cron 调度器状态
~/.nvm/versions/node/v22.22.2/bin/openclaw cron status
```

---

**创建日期**: 2026-04-22
**继承自**: 田螺姑娘自检报告（2026-04-18）