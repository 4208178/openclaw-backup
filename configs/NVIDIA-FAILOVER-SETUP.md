# NVIDIA API 故障转移配置指南

**更新日期**: 2026-04-22 16:01

---

## 🎯 配置结构

### 主配置 (Priority 1)
```json
{
  "providers": {
    "nvidia": {
      "baseUrl": "https://integrate.api.nvidia.com/v1",
      "apiKey": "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",
      "failoverApiKey": "待填写的备用 Key",
      ...
    }
  }
}
```

### 备用配置 (Priority 2)
```json
{
  "providers": {
    "nvidia-backup": {
      "baseUrl": "https://integrate.api.nvidia.com/v1",
      "apiKey": "待填写的备用 Key",
      "priority": 2,
      "description": "NVIDIA 备用配置 - 主配置失效时自动切换"
    }
  }
}
```

---

## 📝 填写备用 API Key 步骤

### 第 1 步：获取 NVIDIA API Key

1. 访问 https://build.nvidia.com/explore/discover
2. 登录 NVIDIA 账号
3. 点击 "Get API Key"
4. 复制新的 API Key（格式：`nvapi-xxxxx`）

### 第 2 步：更新配置

编辑 `~/.openclaw/agents/main/agent/models.json`：

```bash
nano ~/.openclaw/agents/main/agent/models.json
```

替换以下两处：

1. **主配置的 failoverApiKey**:
```json
"failoverApiKey": "你的备用 API Key"
```

2. **备用配置的 apiKey**:
```json
"nvidia-backup": {
  "apiKey": "你的备用 API Key"
}
```

### 第 3 步：验证配置

```bash
# 检查 JSON 格式
cat ~/.openclaw/agents/main/agent/models.json | jq .

# 重启 Gateway（如果需要）
~/.nvm/versions/node/v22.22.2/bin/openclaw gateway restart
```

---

## 🔄 故障转移机制

### 工作原理

1. **主配置优先**: 默认使用 `nvidia` 配置
2. **自动检测失败**: 当 API 返回 401/403/timeout 时
3. **切换到备用**: 自动使用 `nvidia-backup` 配置
4. **日志记录**: 记录切换事件便于排查

### 日志示例

```
WARN: NVIDIA API failed (403), switching to failover
INFO: Using nvidia-backup provider
```

---

## 🧪 测试故障转移

### 手动测试主配置

```bash
curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
  -H "Authorization: Bearer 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" \
  -d '{"model":"qwen/qwen3.5-122b-a10b","messages":[{"role":"user","content":"test"}]}'
```

### 手动测试备用配置

```bash
curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
  -H "Authorization: Bearer 你的备用 Key" \
  -d '{"model":"qwen/qwen3.5-122b-a10b","messages":[{"role":"user","content":"test"}]}'
```

---

## ⚠️ 注意事项

1. **两个 Key 必须独立**: 不要使用相同或关联的 API Key
2. **定期检查有效性**: 建议每月测试一次备用 Key
3. **监控日志**: 注意 `failover` 相关的日志条目
4. **及时更新**: 备用 Key 失效时及时更换

---

## 📊 当前配置状态

| 配置项 | 状态 | API Key |
|--------|------|---------|
| `nvidia.apiKey` | ✅ 有效 | `nvapi-ZE-zRQk0...` |
| `nvidia.failoverApiKey` | ⏳ 待填写 | `待填写` |
| `nvidia-backup.apiKey` | ⏳ 待填写 | `待填写` |

---

## 🛠️ 故障排查

### 问题：故障转移不生效

**可能原因**:
1. `nvidia-backup` 配置格式错误
2. 备用 Key 也失效
3. JSON 格式错误导致配置加载失败

**解决方法**:
```bash
# 检查 JSON 语法
jq . ~/.openclaw/agents/main/agent/models.json

# 查看 Gateway 日志
tail -100 /tmp/openclaw/openclaw-*.log | grep -E "(nvidia|failover|error)"

# 强制重启 Gateway
~/.nvm/versions/node/v22.22.2/bin/openclaw gateway restart
```

---

**维护者**: 田螺姑娘  
**配置完成时间**: 2026-04-22 16:01