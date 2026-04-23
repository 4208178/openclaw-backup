#!/bin/bash
# 配置文件备份脚本
# 用法：./config-backup.sh [备份类型]
# 备份类型：full(完整), models(仅模型), weixin(仅微信)

BACKUP_BASE="$HOME/.openclaw/config-backup"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_DIR="$BACKUP_BASE/$TIMESTAMP"

# 创建备份目录
mkdir -p "$BACKUP_DIR"

# 备份类型
BACKUP_TYPE="${1:-full}"

echo "📦 开始备份配置文件..."
echo "📁 备份目录：$BACKUP_DIR"

case "$BACKUP_TYPE" in
    "full")
        echo "🔄 备份完整配置..."
        cp "$HOME/.openclaw/openclaw.json" "$BACKUP_DIR/" 2>/dev/null && echo "✅ openclaw.json"
        cp "$HOME/.openclaw/agents/main/agent/models.json" "$BACKUP_DIR/" 2>/dev/null && echo "✅ models.json"
        cp -r "$HOME/.openclaw/openclaw-weixin/accounts" "$BACKUP_DIR/" 2>/dev/null && echo "✅ 微信账号"
        ;;
    "models")
        echo "🔄 备份模型配置..."
        cp "$HOME/.openclaw/agents/main/agent/models.json" "$BACKUP_DIR/" 2>/dev/null && echo "✅ models.json"
        ;;
    "weixin")
        echo "🔄 备份微信配置..."
        cp -r "$HOME/.openclaw/openclaw-weixin/accounts" "$BACKUP_DIR/" 2>/dev/null && echo "✅ 微信账号"
        ;;
    *)
        echo "❌ 未知的备份类型：$BACKUP_TYPE"
        echo "用法：./config-backup.sh [full|models|weixin]"
        exit 1
        ;;
esac

# 清理旧备份（保留最近 7 天）
echo "🧹 清理旧备份..."
find "$BACKUP_BASE" -type d -mtime +7 -exec rm -rf {} \; 2>/dev/null

echo "✅ 备份完成！"
echo "📋 备份内容:"
ls -lh "$BACKUP_DIR"
