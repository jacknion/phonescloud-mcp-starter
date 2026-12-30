# Phones-Cloud（蜂壳云）MCP 快速上手模板

这是一个极简、拿来即用的开源配置与提示词模板仓，帮助你把 **Claude Code、Codex、Cursor 等 AI Agent** 通过 `phones-cloud-cli` 或原生 **MCP（远程 Streamable HTTP / 本地 stdio）** 接入 **真实安卓手机**，跑通带真机截图证据的移动端验收与授权自动化。

- 🌐 中文开发者文档：https://www.phones-cloud.cn/developer-cli?src=x_github_starter
- 📱 自有闲置旧安卓免费接入（Beta BYOD）：https://www.phones-cloud.cn/self-registered?src=x_github_starter
- 🐧 免 Root 原生 ARM64 Debian 12 文档：https://www.phones-cloud.cn/linux-container?src=x_github_starter
- 💬 使用交流与场景点菜：欢迎直接在仓库 **GitHub Discussions** 发帖讨论

---

## 1. 两种零负担试跑方式

1. **云端托管骁龙 8 Gen 2 实体真机**（8G 运存 / 256G 存储，免维护 USB 线与 Wi-Fi，支持 2 元体验 2 小时，具体以官网当日页面为准）：https://www.phones-cloud.cn/pricing?src=x_github_starter
2. **自有旧安卓 / Win / Mac 接入（Beta BYOD）**：1 台自有设备支持循环免费领 7 天续期，适合先零成本验证整套链路（目前处于持续完善的测试阶段，不建议直接用于关键生产业务）。

---

## 2. 5 分钟接入 MCP

### 方式 A：远程 Streamable HTTP MCP（免装本地 CLI）

参考 [`configs/mcp-remote-http.json`](./configs/mcp-remote-http.json)（国内站点可将域名换为 `https://www.phones-cloud.cn/api/mcp`）：

```json
{
  "mcpServers": {
    "phones-cloud": {
      "url": "https://www.phones-cloud.cn/api/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### 方式 B：本地 `stdio` MCP（配合 `phones-cloud-cli`）

先从官网下载并配置 API Key（切勿将真实 API Key 提交到代码仓）：

```bash
curl -Lo phones-cloud-cli https://www.phones-cloud.cn/static/cli/phones-cloud-cli-darwin-arm64
chmod +x phones-cloud-cli
sudo mv phones-cloud-cli /usr/local/bin/
phones-cloud-cli auth set-key
phones-cloud-cli device list
phones-cloud-cli device use <YOUR_DEVICE_ID>
```

再将 [`configs/mcp-local-stdio.json`](./configs/mcp-local-stdio.json) 加入你的 MCP 客户端配置即可。

---

## 3. 开箱即用的 3 套真机验收 Prompt 模板

别再对 AI 说“帮我把整个 App 测一遍”（极易迷路烧 Token）。推荐按这 3 个循序渐进模板落地：

1. [`prompts/01-readonly-smoke.md`](./prompts/01-readonly-smoke.md) — **只读最小闭环**：列设备 → 查状态 → 截屏识别（先验证看得见，再允许点）
2. [`prompts/02-apk-version-regression.md`](./prompts/02-apk-version-regression.md) — **双版本 APK 截图回归验收**：装包 → 打开 → 进设置核对版本号 → 保存截图对比报告
3. [`prompts/03-human-in-the-loop-guardrails.md`](./prompts/03-human-in-the-loop-guardrails.md) — **安全与人工接管红线**：遇到敏感权限弹窗、真实账号登录、支付密码页（`FLAG_SECURE` 黑屏）或不可逆删除时立刻暂停交人工

---

## 4. 合规与安全边界

- 仅限对**自有或已获明确授权**的应用与虚构样例测试账号执行自动化验收，严禁用于未授权第三方平台违规操作或绕过风控；
- 绝不将个人主力机交给 AI 执行无人值守点击；
- 支付/密码页远程黑屏属于安卓 `FLAG_SECURE` 系统隐私保护机制，不是故障。
