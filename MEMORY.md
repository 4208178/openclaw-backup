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
 - **清理操作必须使用 `cp` 而非 `mv`，并验证复制成功** (2026-04-27 教训)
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
6. **清理操作规则** (2026-04-27 新增):
   - 禁止直接使用 `mv` 移动文件到回收站（不可靠）
   - 必须使用 `cp` 先复制，验证成功后再删除源文件
   - 清理前必须确认源文件存在、创建带时间戳的回收站子目录
   - 复制后必须验证成功（`du -sh` 对比），再删除源文件
   - 最终确认回收站内容完整后再报告
   - 工具限制（如 `npm cache clean`）必须提前明确说明

### 自定义技能 (2026-04-24 恢复)
- 位置：`/home/myuser/.openclaw/workspace/skills/`
- 数量：13 个
- 列表：
 1. `agent-browser` - 浏览器自动化控制
 2. `agent-browser-clawdbot` - ClawDBot 专用浏览器代理
 3. `elite-longterm-memory` - 高级长期记忆管理
 4. `email-notification` - 邮件通知功能
 5. `evolution-engine` - 自我进化引擎
 6. `find-skill` - 技能查找工具
 7. `handsfree-windows-control` - 免提 Windows 控制
 8. `local-backup` - 本地备份功能
 9. `nano-pdf` - PDF 处理工具
 10. `skill-vetter` - 技能质量检查器
 11. `vlm` - 视觉语言模型接口
 12. `windows-bridge` - Windows 桥接服务
 13. `xiucheng-self-improving-agent` - 自改进代理

### 2026-04-27 - 系统清理事件
- **问题**: `mv` 命令实际执行了直接删除，而非移动到回收站
- **影响**: 以下文件永久丢失（无备份）：
 1. `/home/myuser/openclaw-config-backup/` (401MB) - 4月23日创建的配置备份
 2. `/home/myuser/.paddlex/` (210MB) - PaddleX 模型缓存
 3. `/home/myuser/.cache/*` (~680MB) - 系统缓存
 4. `/home/myuser/.openclaw/workspace/skills-backup-20260424.tar.gz` (150KB) - 技能压缩包
- **安全保留**:
 - ✅ 13 个自定义技能完整保留
 - ✅ 当前 OpenClaw 配置运行正常
 - ✅ 4 月 21 日备份 `/home/myuser/.openclaw_backup_20260421/` 仍存在

---
*最后更新: 2026-04-27 08:45*
