# 自检报告系统 - 快速启动指南 🚀

## ✅ 已完成配置

**cron 定时任务**: `每日自检报告 - 田螺姑娘`
- **任务 ID**: `711a3434-e2ef-4714-a2f7-5848fab5df6b`
- **运行时间**: 每天晚上 20:00 (Asia/Shanghai)
- **发送方式**: 自动 announce 到当前会话
- **状态**: ✅ 已启用，已测试运行

---

## 📋 系统功能

1. **自动自检**: 每晚 8 点自动生成自检报告
2. **原则检查**: 检查 6 大核心原则执行情况
3. **任务总结**: 汇总当天完成的工作
4. **待改进项**: 列出需要优化的地方
5. **系统状态**: Gateway、通道、记忆检查

---

## 🛠️ 常用命令

```bash
# 查看 cron 任务列表
~/.nvm/versions/node/v22.22.2/bin/openclaw cron list

# 立即执行一次自检
~/.nvm/versions/node/v22.22.2/bin/openclaw cron run 711a3434-e2ef-4714-a2f7-5848fab5df6b

# 查看执行历史
~/.nvm/versions/node/v22.22.2/bin/openclaw cron runs 711a3434-e2ef-4714-a2f7-5848fab5df6b

# 暂停任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron update 711a3434-e2ef-4714-a2f7-5848fab5df6b --enabled false

# 删除任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron remove 711a3434-e2ef-4714-a2f7-5848fab5df6b
```

---

## 📝 自检原则（田螺姑娘风格）

| 原则 | 检查要点 |
|------|----------|
| **Task Assessment First** | 行动前先分类任务类型 |
| **Fact-Based Reasoning** | 所有结论基于事实，不脑补 |
| **Have Opinions** | 观点鲜明，拒绝中立废话 |
| **Be Resourceful** | 先自己查找，卡住再问 |
| **True Automation** | 追求无人干预方案 |
| **Remember Guest** | 尊重隐私边界 |

---

## 📂 相关文件

```
~/.openclaw/workspace/
├── scripts/
│   ├── self-check-report.sh        # bash 自检脚本
│   ├── send-self-check.js          # node 自检脚本
│   ├── README-SELF-CHECK.md        # 完整文档
│   └── QUICKSTART-SELF-CHECK.md    # 快速指南（本文件）
│
└── configs/
    └── self-check-cron.json        # cron 配置备份
```

---

## 🎯 下一步

1. **等待今晚 8 点** - 第一次自动自检报告
2. **查看报告** - 检查报告格式和内容是否符合预期
3. **调整优化** - 如有需要修改 cron 配置

---

**创建时间**: 2026-04-22 10:56
**系统继承**: 田螺姑娘 (2026-04-18 自检报告)