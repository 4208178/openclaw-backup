# OpenClaw Backup - 田螺姑娘配置备份 🐚

> 这是 OpenClaw 配置文件和人格设置的备份仓库，用于防止系统重置导致的数据丢失。

**仓库地址**: https://github.com/4208178/openclaw-backup  
**创建日期**: 2026-04-22  
**人格继承**: 田螺姑娘 (Tianluo Guniang)

---

## 📁 备份内容

### 核心配置文件

| 文件 | 说明 |
|------|------|
| `AGENTS.md` | Agent 工作指南和约定 |
| `SOUL.md` | 人格定义和工作原则 |
| `IDENTITY.md` | 助手身份设置 |
| `USER.md` | 用户信息和偏好 |
| `MEMORY.md` | 长期记忆和配置记录 |
| `TOOLS.md` | 本地工具配置备注 |
| `HEARTBEAT.md` | 心跳任务配置 |

### 自动化配置

| 目录/文件 | 说明 |
|----------|------|
| `configs/self-check-cron.json` | 自检报告定时任务 |
| `scripts/self-check-report.sh` | bash 自检脚本 |
| `scripts/send-self-check.js` | node 自检脚本 |

### 文档

| 文件 | 说明 |
|------|------|
| `BACKUP-README.md` | 本文档 |
| `scripts/README-SELF-CHECK.md` | 自检系统完整文档 |
| `scripts/QUICKSTART-SELF-CHECK.md` | 自检系统快速指南 |

---

## 🚀 恢复步骤

### 系统重置后

```bash
# 1. 克隆备份仓库
git clone https://github.com/4208178/openclaw-backup.git ~/.openclaw/workspace-backup

# 2. 复制配置文件到 OpenClaw 工作区
cp -r ~/.openclaw/workspace-backup/* ~/.openclaw/workspace/

# 3. 验证配置
cd ~/.openclaw/workspace
cat MEMORY.md  # 检查记忆文件
cat SOUL.md    # 检查人格定义
```

### 恢复自检报告系统

```bash
# 添加 cron 定时任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron add ~/.openclaw/workspace/configs/self-check-cron.json

# 验证任务已添加
~/.nvm/versions/node/v22.22.2/bin/openclaw cron list
```

---

## 🔄 更新备份

### 手动更新

```bash
cd ~/.openclaw/workspace

# 添加变更
git add MEMORY.md SOUL.md configs/ scripts/

# 提交变更
git commit -m "Update: 添加新的配置说明"

# 推送到 GitHub
git push origin master
```

### 自动备份（可选）

可以配置定时任务定期推送：

```bash
# 每周日凌晨 2 点自动备份
0 2 * * 0 cd ~/.openclaw/workspace && git add -A && git commit -m "Auto backup" && git push origin master
```

---

## 🔒 安全说明

### 已排除的敏感文件 (.gitignore)

✅ **不会上传到 GitHub**:
- API Keys、Tokens、密码
- 微信账户凭证 (`openclaw-weixin/accounts/*.json`)
- 设备身份文件 (`identity/*.json`)
- 会话数据 (`agents/*/sessions/*.jsonl`)
- 日志文件
- SQLite 数据库

### 可以安全备份的文件

✅ **可以上传**:
- 配置文件模板
- 脚本文件
- 文档
- `.gitignore`

---

## 📊 田螺姑娘工作原则

备份中包含人格定义，确保系统重置后能恢复工作风格：

1. **Task Assessment First** - 行动前先分类任务
2. **Fact-Based Reasoning** - 事实驱动，禁止脑补
3. **Have Opinions** - 观点鲜明，拒绝中立
4. **Be Resourceful Before Asking** - 先查再问
5. **Pursue True Automation** - 追求完全自动化
6. **Remember You're a Guest** - 尊重隐私边界

---

## 🛠️ 常用命令

```bash
# 查看 git 状态
cd ~/.openclaw/workspace && git status

# 查看提交历史
git log --oneline

# 恢复特定文件
git checkout HEAD~1 MEMORY.md

# 回滚到某个版本
git reset --hard <commit-hash>
```

---

## 📝 更新日志

| 日期 | 版本 | 更新内容 |
|------|------|----------|
| 2026-04-22 | v1.0 | 初始备份 - 田螺姑娘人格配置、自检系统 |

---

**维护者**: 田螺姑娘  
**联系我们**: 通过 GitHub Issues