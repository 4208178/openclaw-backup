#!/bin/bash
# OpenClaw 备份仓库初始化脚本
# 用法：./setup-backup.sh <github-username>

set -e

GITHUB_USER="${1:-4208178}"
REPO_NAME="openclaw-backup"
WORKSPACE="$HOME/.openclaw/workspace"

echo "🚀 OpenClaw 备份仓库初始化"
echo "================================"
echo ""

cd "$WORKSPACE"

# 初始化 git（如果还没有）
if [ ! -d ".git" ]; then
    echo "📦 初始化 git 仓库..."
    git init
    git config user.email "${GITHUB_USER}@users.noreply.github.com"
    git config user.name "${GITHUB_USER}"
fi

# 创建 .gitignore
if [ ! -f ".gitignore" ]; then
    echo "📝 创建 .gitignore..."
    cat > .gitignore << 'EOF'
# 敏感信息
*.key
*.pem
*.env
*secret*
*token*
openclaw.json
openclaw-weixin/accounts/*.json
identity/*.json
logs/*
*.sqlite
EOF
    git add .gitignore
    git commit -m "Add .gitignore"
fi

# 添加核心文件
echo "📋 添加配置文件..."
git add MEMORY.md SOUL.md IDENTITY.md USER.md AGENTS.md TOOLS.md HEARTBEAT.md 2>/dev/null || true

# 添加配置和脚本
git add configs/ scripts/ 2>/dev/null || true

# 检查是否有变更
if git diff --cached --quiet; then
    echo "✅ 没有需要提交的变更"
else
    git commit -m "Backup: $(date '+%Y-%m-%d %H:%M')"
fi

# 检查远程仓库
if git remote get-url origin >/dev/null 2>&1; then
    echo "✅ 远程仓库已配置"
    REMOTE_URL=$(git remote get-url origin)
    echo "   $REMOTE_URL"
else
    echo "🔗 配置远程仓库..."
    echo "请手动创建仓库后运行："
    echo "  git remote add origin https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
    echo "  git push -u origin master"
fi

echo ""
echo "✅ 初始化完成！"
echo ""
echo "📍 下一步:"
echo "   1. 在 GitHub 创建仓库：https://github.com/new"
echo "   2. 命名仓库：${REPO_NAME}"
echo "   3. 运行：git remote add origin https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
echo "   4. 运行：git push -u origin master"