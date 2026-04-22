# OpenClaw 当前配置总结

**更新日期**: 2026-04-22 15:32  
**系统版本**: OpenClaw 2026.4.15

---

## 🤖 当前使用模型

### 主模型 (Active)
- **提供商**: 硅基流动 (SiliconFlow)
- **模型 ID**: `siliconflow/Qwen/Qwen3.5-397B-A17B`
- **API Key**: `sk-ynuufcxjpkdrvgszrhsdgmnaragfphcboanugrwfpnvledir`
- **Base URL**: `https://api.siliconflow.cn/v1`
- **上下文**: 262k tokens
- **状态**: ✅ 正常运行

---

## 🔑 NVIDIA API 配置

### 主 Key (有效 ✅)
```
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
```
- **Base URL**: `https://integrate.api.nvidia.com/v1`
- **可用模型**: 
  - ✅ `qwen/qwen3.5-122b-a10b` (测试通过)
  - ⚠️ `z-ai/glm-5.1` (超时/不稳定)
- **状态**: ✅ 已配置，Gateway 已热重载

### 备用 Key (失效 ❌)
```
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
```
- **状态**: ❌ 403 Forbidden
- **建议**: 需要从 NVIDIA 开发者平台重新生成

---

## 📁 配置文件位置

| 文件 | 用途 | 状态 |
|------|------|------|
| `~/.openclaw/agents/main/agent/models.json` | 模型配置 | ✅ 已更新 |
| `~/.openclaw/openclaw.json` | 网关配置 | ✅ 自动同步 |
| `configs/NVIDIA-API-BACKUP.md` | API Key 备份文档 | ✅ 已创建 |
| `configs/CURRENT-CONFIG-SUMMARY.md` | 本文档 | ✅ 当前 |

---

## 🧪 问题诊断记录

### 问题：NVIDIA API 无响应

**时间**: 2026-04-22 15:29

**症状**:
- API 返回 `{ "errcode": -14, "errmsg": "session timeout" }`
- curl 测试返回 `403 Forbidden`

**根因**:
- 旧 API Key `nvapi-FtNBOxZ...` 已失效

**解决方案**:
1. 更新 `models.json` 中的 `apiKey` 为有效 Key
2. Gateway 自动检测到配置变更并热重载
3. 验证新 Key 可用 (curl 测试成功)

**验证命令**:
```bash
curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
  -H "Authorization: Bearer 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" \
  -d '{"model":"qwen/qwen3.5-122b-a10b","messages":[{"role":"user","content":"test"}]}'
```

---

## 📊 其他配置

### 微信通道
- **状态**: ✅ 已连接
- **账号**: `625df4107683@im.bot`
- **用户 ID**: `o9cq80_f-P63Bd7aJBihxn5a1GJc@im.wechat`

### 自检报告 Cron
- **Job ID**: `711a3434-e2ef-4714-a2f7-5848fab5df6b`
- **时间**: 每天 20:00 (Asia/Shanghai)
- **状态**: ✅ 已启用

### GitHub 备份
- **仓库**: https://github.com/4208178/openclaw-backup
- **状态**: ⏳ 本地已配置，待推送 (网络问题)

### claude-code-haha 项目
- **位置**: `/workspace/claude-code-haha/`
- **状态**: ✅ 已克隆
- **来源**: https://github.com/Housetan218/claude-code-haha

---

## 🔄 热重载日志

```
INFO: config change detected; evaluating reload (models.providers.nvidia.apiKey)
INFO: config hot reload applied (models.providers.nvidia.apiKey)
```

Gateway 在 `2026-04-22T14:57:39` 自动检测到配置变更并成功应用，无需手动重启。

---

## ⚠️ 待办事项

1. **推送 GitHub 备份** - 网络恢复后执行 `git push`
2. **微信消息测试** - Token 已更新，需要验证发送功能
3. **备用 API Key** - 从 NVIDIA 获取新的备用 Key

---

**维护者**: 田螺姑娘  
**最后更新**: 2026-04-22 15:32