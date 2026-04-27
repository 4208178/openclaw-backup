#!/bin/bash
# 田芯管家 - GitHub 仓库管理脚本
# 用法：./github-manager.sh [push|pull|status|create-repo]

ACTION=${1:-status}
REPO_URL=${2:-""}

cd /home/myuser/.openclaw/workspace

case $ACTION in
  push)
    echo "正在推送到 GitHub..."
    git push origin main
    ;;
  pull)
    echo "正在从 GitHub 拉取..."
    git pull origin main
    ;;
  status)
    echo "仓库状态:"
    git status --short
    git log --oneline -3
    ;;
  create-repo)
    if [ -z "$REPO_URL" ]; then
      echo "错误：请提供仓库 URL (例如: https://github.com/username/repo)"
      exit 1
    fi
    echo "关联远程仓库: $REPO_URL"
    git remote add origin "$REPO_URL" 2>/dev/null || git remote set-url origin "$REPO_URL"
    echo "正在推送..."
    git push -u origin main
    echo "✅ 仓库已关联并推送。"
    ;;
  *)
    echo "用法：$0 [push|pull|status|create-repo <repo_url>]"
    ;;
esac
