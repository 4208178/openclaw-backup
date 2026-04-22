# NVIDIA API Key 备份配置

**更新日期**: 2026-04-22

---

## 🔑 API Key 状态

### ✅ 主 Key (使用中)
```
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
```
- **状态**: ✅ 有效
- **测试模型**: qwen/qwen3.5-122b-a10b
- **测试结果**: 正常响应
- **位置**: `models.json` 中已更新

### ❌ 备用 Key (已失效)
```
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
```
- **状态**: ❌ 403 Forbidden
- **需要**: 重新生成或从 NVIDIA 开发者平台获取新 key
- **获取地址**: https://build.nvidia.com/explore/discover

---

## 🧪 测试结果

### 2026-04-22 15:29 测试

| 模型 | API Key | 结果 |
|------|---------|------|
| qwen/qwen3.5-122b-a10b | nvapi-FtNBOxZ... | ❌ 403 Forbidden |
| qwen/qwen3.5-122b-a10b | nvapi-ZE-zRQk0... | ✅ 正常 |
| z-ai/glm-5.1 | nvapi-ZE-zRQk0... | ⚠️ 超时 (可能模型不可用) |

---

## 📁 配置文件位置

### 主要配置
- `~/.openclaw/agents/main/agent/models.json` - 当前使用的配置
- `~/.openclaw/openclaw.json` - 网关级配置

### 备份记录
- `~/.openclaw/workspace/configs/NVIDIA-API-BACKUP.md` - 本文档

---

## 🛠️ 更新步骤

### 当主 Key 失效时

1. **获取新 Key**:
   - 访问 https://build.nvidia.com/explore/discover
   - 登录 NVIDIA 账号
   - 生成新的 API Key

2. **更新配置**:
   ```bash
   # 编辑 models.json
   nano ~/.openclaw/agents/main/agent/models.json
   
   # 更新 apiKey 字段
   # 将旧 key 移到 fallbackApiKey
   # 填入新 key 到 apiKey
   ```

3. **重启 Gateway**:
   ```bash
   ~/.nvm/versions/node/v22.22.2/bin/openclaw gateway restart
   ```

4. **测试验证**:
   ```bash
   curl -X POST "https://integrate.api.nvidia.com/v1/chat/completions" \
     -H "Authorization: Bearer <new-key>" \
     -d '{"model":"qwen/qwen3.5-122b-a10b","messages":[{"role":"user","content":"test"}]}'
   ```

---

## 📊 可用模型

### NVIDIA API 推荐模型

| 模型 ID | 名称 | 上下文 | 状态 |
|--------|------|--------|------|
| `qwen/qwen3.5-122b-a10b` | Qwen3.5-122B | 131k | ✅ 测试通过 |
| `z-ai/glm-5.1` | GLM-5.1 | 131k | ⚠️ 超时/不稳定 |

---

## ⚠️ 注意事项

1. **Key 失效原因**:
   - Key 过期
   - 超出配额
   - 账号问题
   - API 版本变更

2. **定期检查**:
   - 建议每月检查一次 API Key 有效性
   - 监控使用量避免超限

3. **安全提示**:
   - API Key 等同密码，不要公开分享
   - 定期轮换 Key
   - 发现泄露立即撤销

---

**维护者**: 田螺姑娘  
**最后检查**: 2026-04-22 15:29