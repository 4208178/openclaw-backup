# 🚨 OpenClaw 系统重置恢复指南

> 当系统重置、重装或配置丢失时，按此指南快速恢复。

---

## ⚡ 快速恢复（3 步）

### 第 1 步：克隆备份仓库

```bash
# 克隆备份到临时目录
git clone https://github.com/4208178/openclaw-backup.git /tmp/openclaw-backup
```

### 第 2 步：复制核心配置文件

```bash
# 复制配置文件到 OpenClaw 工作区
cp /tmp/openclaw-backup/MEMORY.md ~/.openclaw/workspace/
cp /tmp/openclaw-backup/SOUL.md ~/.openclaw/workspace/
cp /tmp/openclaw-backup/IDENTITY.md ~/.openclaw/workspace/
cp /tmp/openclaw-backup/USER.md ~/.openclaw/workspace/
cp /tmp/openclaw-backup/AGENTS.md ~/.openclaw/workspace/
cp /tmp/openclaw-backup/TOOLS.md ~/.openclaw/workspace/

# 复制配置和脚本
cp -r /tmp/openclaw-backup/configs ~/.openclaw/workspace/
cp -r /tmp/openclaw-backup/scripts ~/.openclaw/workspace/
```

### 第 3 步：恢复自检报告系统

```bash
# 添加 cron 定时任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron add ~/.openclaw/workspace/configs/self-check-cron.json

# 验证任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron list
```

---

## 📋 完整恢复清单

### ✅ 核心文件恢复

- [ ] `MEMORY.md` - 长期记忆
- [ ] `SOUL.md` - 人格定义
- [ ] `IDENTITY.md` - 助手身份
- [ ] `USER.md` - 用户信息
- [ ] `AGENTS.md` - 工作指南
- [ ] `TOOLS.md` - 工具配置
- [ ] `HEARTBEAT.md` - 心跳任务

### ✅ 自动化配置

- [ ] `configs/self-check-cron.json` - 自检定时任务
- [ ] `scripts/` - 所有脚本文件

### ✅ 验证恢复

```bash
# 检查文件是否存在
ls -la ~/.openclaw/workspace/MEMORY.md
ls -la ~/.openclaw/workspace/SOUL.md
ls -la ~/.openclaw/workspace/configs/
ls -la ~/.openclaw/workspace/scripts/

# 验证 cron 任务
~/.nvm/versions/node/v22.22.2/bin/openclaw cron list

# 查看记忆内容
cat ~/.openclaw/workspace/MEMORY.md
```

---

## 🔧 进阶恢复

### 恢复 Git 历史

```bash
# 如果想恢复完整的 git 历史
cd ~/.openclaw/workspace
git remote add backup https://github.com/4208178/openclaw-backup.git
git fetch backup
git merge backup/master --allow-unrelated-histories
```

### 恢复特定文件版本

```bash
# 查看历史版本
cd ~/.openclaw/workspace && git log --oneline MEMORY.md

# 恢复到某个版本
git checkout <commit-hash> MEMORY.md
```

---

## ⚠️ 注意事项

### 不要从备份恢复的文件

❌ **以下文件不应该从 GitHub 备份恢复**（包含敏感信息）：

- `openclaw.json` - 包含 API keys
- `openclaw-weixin/accounts/*.json` - 微信账户凭证
- `identity/*.json` - 设备身份
- `agents/*/sessions/*.jsonl` - 会话历史
- `memory/*.sqlite` - 向量数据库
- `logs/*` - 日志文件

这些文件需要重新生成或通过本地备份恢复。

### 需要重新配置的内容

⚠️ **以下内容需要重新配置**：

1. **API Keys** - 从密码管理器或原始来源恢复
2. **微信登录** - 重新扫描二维码
3. **自定义模型配置** - `agents/main/agent/models.json`
4. **本地数据库** - 记忆向量索引

---

## 📞 获得帮助

如果恢复过程中遇到问题：

1. 检查 GitHub 仓库：https://github.com/4208178/openclaw-backup
2. 查看提交历史确认备份版本
3. 通过 GitHub Issues 报告问题

---

## 🔄 备份最佳实践

### 定期更新备份

```bash
# 每周手动更新一次
cd ~/.openclaw/workspace
git add MEMORY.md SOUL.md configs/ scripts/
git commit -m "Weekly backup: $(date '+%Y-%m-%d')"
git push origin master
```

### 重要变更后更新

当发生以下情况时立即备份：

- 修改了 `SOUL.md` 或 `MEMORY.md`
- 添加了新的 cron 任务
- 创建了新的脚本或配置
- 系统升级前

---

**最后更新**: 2026-04-22  
**备份版本**: v1.0  
**田螺姑娘人格配置**