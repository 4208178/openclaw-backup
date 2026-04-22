#!/bin/bash
# OpenClaw 备份推送脚本
# 用法: ./push-backup.sh [--force]

set -e

REPO_URL="https://github.com/4208178/openclaw-backup.git"
WORKSPACE="$HOME/.openclaw/workspace"

cd "$WORKSPACE"

echo "🔍 检查 git 状态..."
git status --short

# 如果有未提交的变更，提示用户
if [ -n "$(git status --porcelain)" ]; then
    echo ""
    echo "⚠️  发现未提交的变更"
    read -p "是否添加所有变更并提交？(y/N) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add -A
        git commit -m "Auto backup: $(date '+%Y-%m-%d %H:%M')"
    fi
fi

echo ""
echo "🚀 推送到 GitHub..."
if [ "$1" == "--force" ]; then
    git push -f origin master
else
    git push origin master
fi

echo ""
echo "✅ 备份完成！"
echo "📍 仓库地址：$REPO_URL"