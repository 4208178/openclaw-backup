# NVIDIA 模型配置更新

**更新日期**: 2026-04-22 16:02

---

## 📊 变更总结

### 新增模型
- ✅ `deepseek-ai/deepseek-v3.2` - DeepSeek-V3.2

### 替换模型
- ❌ ~~`z-ai/glm-5.1`~~ → ✅ `z-ai/glm-4.7` - GLM-4.7

---

## 🎯 当前 NVIDIA 可用模型

| 模型 ID | 名称 | 状态 | 备注 |
|--------|------|------|------|
| `qwen/qwen3.5-122b-a10b` | Qwen3.5-122b | ✅ 可用 | 主力模型 |
| `z-ai/glm-4.7` | GLM-4.7 | ✅ 新增 | 替换 GLM-5.1 |
| `deepseek-ai/deepseek-v3.2` | DeepSeek-V3.2 | ✅ 新增 | 新增强大模型 |

---

## 📁 配置文件位置

- **主配置**: `~/.openclaw/agents/main/agent/models.json`
- **备用配置**: `nvidia-backup` providers（同样更新）

---

## 🔄 故障转移机制

### 主配置 (nvidia)
- **API Key**: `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`
- **Failover Key**: `待填写的备用 API Key`

### 备用配置 (nvidia-backup)
- **API Key**: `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`
- **Priority**: 2 (自动故障转移)

---

## 🧪 验证命令

### 测试 DeepSeek-V3.2
```bash
curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
  -H "Authorization: Bearer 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" \
  -d '{"model":"deepseek-ai/deepseek-v3.2","messages":[{"role":"user","content":"Hello"}]}'
```

### 测试 GLM-4.7
```bash
curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
  -H "Authorization: Bearer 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" \
  -d '{"model":"z-ai/glm-4.7","messages":[{"role":"user","content":"test"}]}'
```

---

## ⚠️ 注意事项

1. **GLM-5.1 已移除**: 如需要可手动添加回配置
2. **备用 Key 待填写**: `failoverApiKey` 字段仍需要填写
3. **Gateway 热重载**: 配置变更后自动检测并应用

---

## 📝 模型说明

### DeepSeek-V3.2
- **提供商**: 深度求索 (DeepSeek)
- **类型**: 大型语言模型
- **适用场景**: 复杂推理、代码生成、多轮对话

### GLM-4.7
- **提供商**: 智谱 AI (Zhipu)
- **类型**: 大型语言模型
- **适用场景**: 中文理解、知识问答、文本生成

---

**维护者**: 田螺姑娘  
**配置时间**: 2026-04-22 16:02