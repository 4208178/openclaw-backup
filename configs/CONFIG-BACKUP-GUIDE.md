# 配置文件备份指南

**创建日期**: 2026-04-23  
**维护者**: 田螺姑娘

---

## ⚠️ 重要原则

> **未经用户明确允许，绝不修改任何配置文件。**

---

## 📁 备份位置

```
~/.openclaw/config-backup/
├── 2026-04-23_14-14-05/
│   ├── openclaw.json
│   └── models.json
├── 2026-04-23_10-00-00/
│   └── ...
└── ...
```

每个备份目录包含时间戳，保留最近 7 天的备份。

---

## 🛠️ 备份方式

### 方式 1：使用备份脚本（推荐）

```bash
# 进入脚本目录
cd ~/.openclaw/workspace/scripts/

# 完整备份（所有配置）
./config-backup.sh full

# 仅备份模型配置
./config-backup.sh models

# 仅备份微信账号
./config-backup.sh weixin
```

### 方式 2：手动备份

```bash
# 创建带时间戳的备份目录
BACKUP_DIR=~/.openclaw/config-backup/$(date +%Y-%m-%d_%H-%M-%S)
mkdir -p "$BACKUP_DIR"

# 复制配置文件
cp ~/.openclaw/openclaw.json "$BACKUP_DIR/"
cp ~/.openclaw/agents/main/agent/models.json "$BACKUP_DIR/"
cp -r ~/.openclaw/openclaw-weixin/accounts "$BACKUP_DIR/"

# 查看备份
ls -lh "$BACKUP_DIR"
```

---

## 📋 关键配置文件清单

| 文件 | 说明 | 备份脚本参数 |
|------|------|-------------|
| `~/.openclaw/openclaw.json` | 主配置文件 | `full` |
| `~/.openclaw/agents/main/agent/models.json` | 模型配置 | `full`, `models` |
| `~/.openclaw/openclaw-weixin/accounts/` | 微信账号 | `full`, `weixin` |

---

## 🔄 恢复配置

### 查看可用备份

```bash
ls -lt ~/.openclaw/config-backup/
```

### 恢复配置

```bash
# 找到最近的备份
LATEST_BACKUP=$(ls -t ~/.openclaw/config-backup/ | head -1)

# 恢复 openclaw.json
cp ~/.openclaw/config-backup/$LATEST_BACKUP/openclaw.json ~/.openclaw/

# 恢复 models.json
cp ~/.openclaw/config-backup/$LATEST_BACKUP/models.json ~/.openclaw/agents/main/agent/

# 重启 Gateway
~/.nvm/versions/node/v22.22.2/bin/openclaw gateway restart
```

---

## 🧹 清理旧备份

脚本会自动清理 7 天前的备份。手动清理：

```bash
# 删除 7 天前的备份
find ~/.openclaw/config-backup -type d -mtime +7 -exec rm -rf {} \;
```

---

## 📅 自动备份（可选）

### 使用 cron 每天备份

```bash
# 编辑 crontab
crontab -e

# 添加每天凌晨 2 点备份
0 2 * * * ~/.openclaw/workspace/scripts/config-backup.sh full >> ~/.openclaw/backup.log 2>&1
```

---

## ✅ 最佳实践

1. **修改前备份**: 任何配置变更前手动备份
2. **定期备份**: 建议每天自动备份一次
3. **验证备份**: 定期检查备份文件是否完整
4. **保留策略**: 保留至少 7 天的历史备份
5. **异地备份**: 重要配置可同步到 GitHub 或其他云存储

---

## 🚨 紧急情况

### 配置损坏无法启动

```bash
# 1. 找到最近的可用备份
ls -lt ~/.openclaw/config-backup/

# 2. 恢复配置
cp ~/.openclaw/config-backup/最新时间戳/openclaw.json ~/.openclaw/

# 3. 重启 Gateway
~/.nvm/versions/node/v22.22.2/bin/openclaw gateway restart
```

---

**记住**: 任何配置修改前，先备份！📦
