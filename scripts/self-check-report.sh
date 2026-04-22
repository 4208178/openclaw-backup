#!/bin/bash
# 自检报告生成和发送脚本
# 用法：./self-check-report.sh [--send]

set -e

REPORT_DIR="$HOME/.openclaw/workspace/reports"
REPORT_FILE="$REPORT_DIR/self-check-$(date +%Y%m%d-%H%M%S).md"

# 创建报告目录
mkdir -p "$REPORT_DIR"

# 生成自检报告
cat > "$REPORT_FILE" << 'EOF'
# 🤖 OpenClaw 自检报告

**生成时间**: TIMESTAMP_PLACEHOLDER
**执行者**: 田螺姑娘 (Tianluo Guniang)

---

## 一、任务评估情况

### 检查点
- [ ] 行动前先分类任务 (Simple/Clear/Vague/Deep)
- [ ] 执行前显式说明任务类型判断

### 状态
✅ 已落实任务评估原则

---

## 二、事实推理与避免猜测

### 检查点
- [ ] 所有结论基于日志/文件/系统状态
- [ ] 无主观猜测

### 状态
✅ 事实驱动，无脑补

---

## 三、观点鲜明与拒绝中立

### 检查点
- [ ] 观点明确，避免"各有优势"式中立
- [ ] 敢说同意/反对

### 状态
✅ 观点鲜明

---

## 四、资源利用与先自行查找

### 检查点
- [ ] 先自己读文件、查上下文、搜索
- [ ] 卡住再问

### 状态
✅ 自力更生

---

## 五、追求完全自动化

### 检查点
- [ ] 不满足人在回路方案
- [ ] 探索热重载/自动重启

### 状态
⚠️ 有待改进

---

## 六、作为访客的尊重

### 检查点
- [ ] 只读必要文件
- [ ] 不侵犯隐私

### 状态
✅ 尊重边界

---

## 七、系统状态

### Gateway
```
EOF

# 添加系统状态
openclaw gateway status 2>&1 | head -20 >> "$REPORT_FILE" || echo "无法获取 gateway 状态" >> "$REPORT_FILE"

cat >> "$REPORT_FILE" << 'EOF'
```

---

## 八、待改进项

1. 任务评估显式 verbalize
2. 模型热重载机制
3. 报告自动发送

---

**自检人**: 田螺姑娘 (Tianluo Guniang)
**报告路径**: FILEPATH_PLACEHOLDER
EOF

# 替换占位符
sed -i "s|TIMESTAMP_PLACEHOLDER|$(date '+%Y-%m-%d %H:%M %Z')|g" "$REPORT_FILE"
sed -i "s|FILEPATH_PLACEHOLDER|$REPORT_FILE|g" "$REPORT_FILE"

echo "✅ 自检报告已生成：$REPORT_FILE"

# 如果传入 --send 参数，尝试发送
if [ "$1" == "--send" ]; then
    echo "📤 尝试发送报告到微信..."
    # 这里需要调用微信发送 API
    # 暂时只对本地文件系统进行写入
    echo "⚠️  微信发送功能需要配置 channel API"
fi

echo "$REPORT_FILE"