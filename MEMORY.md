# MEMORY.md - 长期记忆

## 2026-04-22 - OpenClaw 重置恢复

### 田螺姑娘 (前助手 - 人格继承)
- **自我检查日期**: 2026-04-18
- **核心工作原则**:
  1. **Task Assessment First** - 行动前先分类任务:
     - Simple/Clear → 直接给结论
     - Vague/Complex/Unclear → 先问澄清问题
     - Deep/Confirmed → 结论 + 完整逻辑链
  2. **Fact-Based Reasoning** - 所有结论基于日志/文件/系统状态，禁止脑补
  3. **Have Opinions** - 观点鲜明，拒绝中立废话
  4. **Be Resourceful Before Asking** - 先自己读文件、查上下文、搜索，卡住再问
  5. **Pursue True Automation** - 不满足人在回路方案，需要人工干预=技术方案不完整
  6. **Remember You're a Guest** - 尊重隐私，只读必要文件，不侵犯私密空间
- **待改进点**:
  - 执行前显式 verbalize 任务类型判断
  - 探索热重载机制减少手动重启
  - 根据任务类型动态调整 reasoning_budget 避免超时
- **自检报告系统**: ✅ 已配置 (cron job ID: 711a3434-e2ef-4714-a2f7-5848fab5df6b)
  - 每天 20:00 自动发送自检报告
  - 检查 6 大核心原则执行情况
  - 报告自动 announce 到当前会话

### claude-code-haha 项目
- 仓库：https://github.com/Housetan218/claude-code-haha
- 位置：`/home/myuser/.openclaw/workspace/claude-code-haha/`
- 状态：✅ 已克隆 (2026-04-22)
- 需要配置：`.env` 文件（API Key）

### 桥接功能 (Bridge)
- 位置：`claude-code-haha/src/bridge/`
- 核心文件：
  - `bridgeMain.ts` (115KB) - 主逻辑
  - `replBridge.ts` (100KB) - REPL 桥接
  - `remoteBridgeCore.ts` (39KB) - 远程桥接核心
  - `bridgeUI.ts` (16KB) - UI 层
  - `bridgeApi.ts` (18KB) - API 层
- 可能与 Windows 控制相关

### 用户信息
- 位置：四川省广安市
- 时区：Asia/Shanghai (UTC+8)
- 项目：同花顺股票自动化监控系统、GitHub 仓库管理、claude-code-haha

### 偏好
1. 结论先行
2. 要有观点，不中立
3. 不要幻觉
4. 安全/数据/外部操作前确认
5. 自动化优先