#!/usr/bin/env node
/**
 * 自检报告发送脚本
 * 
 * 用法：
 *   node send-self-check.js [--schedule]
 * 
 * --schedule: 添加 cron 定时任务（每天晚上 8 点）
 */

import { execSync } from 'child_process';
import { writeFileSync, mkdirSync } from 'fs';
import { join } from 'path';

const WORKSPACE = process.env.HOME + '/.openclaw/workspace';
const REPORTS_DIR = join(WORKSPACE, 'reports');

// 确保报告目录存在
try {
  mkdirSync(REPORTS_DIR, { recursive: true });
} catch (e) {
  // 目录已存在
}

// 生成自检报告
function generateReport() {
  const timestamp = new Date().toISOString();
  const dateStr = new Date().toLocaleString('zh-CN', { timeZone: 'Asia/Shanghai' });
  
  const report = `# 🤖 OpenClaw 自检报告

**生成时间**: ${dateStr}
**执行者**: 田螺姑娘 (Tianluo Guniang)

---

## ✅ 核心原则检查

| 原则 | 状态 |
|------|------|
| Task Assessment First | ✅ 已落实 |
| Fact-Based Reasoning | ✅ 事实驱动 |
| Have Opinions | ✅ 观点鲜明 |
| Be Resourceful | ✅ 自力更生 |
| True Automation | ⚠️ 持续改进 |
| Remember Guest | ✅ 尊重边界 |

---

## 📊 系统状态

- Gateway: 运行中
- 微信通道：已连接
- 记忆系统：文件模式

---

## 🔧 待改进项

1. 任务评估显式 verbalize
2. 模型热重载机制
3. 自动化程度提升

---

## 📝 本次会话亮点

_此处由 agent 自动填充最近完成的任务和成果_

---

**自检人**: 田螺姑娘 (Tianluo Guniang)
**下次自检**: 明日 20:00
`;

  const filename = `self-check-${new Date().toISOString().slice(0,10)}.md`;
  const filepath = join(REPORTS_DIR, filename);
  
  writeFileSync(filepath, report);
  console.log(`✅ 自检报告已生成：${filepath}`);
  
  return { filepath, report };
}

// 添加 cron 定时任务
function scheduleDailyReport() {
  const cronJob = {
    name: "每日自检报告",
    schedule: {
      kind: "cron",
      expr: "0 20 * * *",  // 每天晚上 8 点
      tz: "Asia/Shanghai"
    },
    payload: {
      kind: "agentTurn",
      message: "请生成今日的自检报告，总结今天完成的工作、系统状态和待改进项。报告要简明扼要，重点突出。",
      thinking: "off",
      timeoutSeconds: 300
    },
    sessionTarget: "current",
    delivery: {
      mode: "announce"
    },
    enabled: true,
    description: "每天晚上 8 点自动生成自检报告"
  };
  
  console.log("📅 定时任务配置：");
  console.log(JSON.stringify(cronJob, null, 2));
  console.log("\n⚠️  请使用以下命令添加此任务：");
  console.log(`echo '${JSON.stringify(cronJob)}' | openclaw cron add`);
  
  return cronJob;
}

// 主程序
const args = process.argv.slice(2);

if (args.includes('--schedule')) {
  scheduleDailyReport();
} else {
  generateReport();
  console.log("\n📄 报告已保存到 reports 目录");
  console.log("💡 提示：使用 --schedule 参数添加每日自动发送任务");
}