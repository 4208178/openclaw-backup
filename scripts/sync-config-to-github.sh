#!/bin/bash
# 将配置同步到 GitHub 备份仓库
# 用法：./sync-config-to-github.sh

cd ~/.openclaw/workspace

echo "📤 同步配置到 GitHub..."

# 添加所有更改
git add .

# 检查是否有更改
if git diff --cached --quiet; then
    echo "ℹ️  没有新的更改"
    exit 0
fi

# 提交更改
git commit -m "Auto-sync config: $(date '+%Y-%m-%d %H:%M:%S')"

# 推送到 GitHub
echo "🚀 推送到 GitHub..."
git push origin master

if [ $? -eq 0 ]; then
    echo "✅ 同步完成！"
    echo "📋 查看：https://github.com/4208178/openclaw-backup"
else
    echo "❌ 推送失败，请检查网络连接"
    exit 1
fi
