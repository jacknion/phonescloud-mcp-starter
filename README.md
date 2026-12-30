# Phones-Cloud MCP Starter

Minimal, copy-paste starter kit for wiring **AI agents** (Claude Code, Codex, Cursor, and MCP-compatible clients) to **real Android devices** via `phones-cloud-cli` and native **MCP (Remote Streamable HTTP + Local stdio)**.

> **Why real Android instead of emulators?**  
> Emulators miss real hardware behavior, OEM quirks, and permission flows; desk USB cables constantly drop; and you should never let an AI agent click around on your daily driver.

- 🌐 English docs & CLI downloads: https://www.phones-cloud.com/developer-cli?src=x_github_starter
- 🇨🇳 中文文档与说明：[README.zh-CN.md](./README.zh-CN.md)
- 💬 Questions, workflows, and feedback: open a thread in **GitHub Discussions**

---

## Two Ways to Try This Workflow

1. **Hosted real Snapdragon 8 Gen 2 cloud Android** (8 GB RAM / 256 GB storage, zero cables or Wi-Fi babysitting, plus a built-in rootless ARM64 Debian 12 Linux container):
   - Pricing & plans: https://www.phones-cloud.com/pricing?src=x_github_starter
2. **Bring Your Own Device — Beta BYOD (Self-Registered Agents)**:
   - Want to test the remote workflow on a spare Android 12+ phone (or Windows/macOS machine) first?
   - Details & agents: https://www.phones-cloud.com/self-registered?src=x_github_starter *(currently in testing — great for experiments and personal evaluation, not for critical production workloads yet).*

---

## 1. Install `phones-cloud-cli`

Download the prebuilt binary for your OS:

```bash
# macOS (Apple Silicon)
curl -Lo phones-cloud-cli https://www.phones-cloud.com/static/cli/phones-cloud-cli-darwin-arm64
chmod +x phones-cloud-cli
sudo mv phones-cloud-cli /usr/local/bin/
phones-cloud-cli --version
```

Other platforms:
- macOS Intel (`amd64`): `https://www.phones-cloud.com/static/cli/phones-cloud-cli-darwin-amd64`
- Linux `amd64`: `https://www.phones-cloud.com/static/cli/phones-cloud-cli-linux-amd64`
- Linux `arm64`: `https://www.phones-cloud.com/static/cli/phones-cloud-cli-linux-arm64`
- Windows `amd64`: `https://www.phones-cloud.com/static/cli/phones-cloud-cli-windows-amd64.exe`

Authenticate with an API key created in your Phones-Cloud dashboard (keep API keys out of git!):

```bash
phones-cloud-cli auth set-key
phones-cloud-cli device list
phones-cloud-cli device use <YOUR_DEVICE_ID>
```

---

## 2. Connect Your AI Agent via MCP

### Option A: Remote Streamable HTTP MCP (zero local binary required)

See [`configs/mcp-remote-http.json`](./configs/mcp-remote-http.json):

```json
{
  "mcpServers": {
    "phones-cloud": {
      "url": "https://www.phones-cloud.com/api/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_API_KEY"
      }
    }
  }
}
```

### Option B: Local `stdio` MCP (via `phones-cloud-cli`)

See [`configs/mcp-local-stdio.json`](./configs/mcp-local-stdio.json):

```json
{
  "mcpServers": {
    "phones-cloud": {
      "command": "phones-cloud-cli",
      "args": ["mcp"]
    }
  }
}
```

---

## 3. Ready-to-Use QA Prompt Templates (Start Here!)

Vague prompts like *"test the whole app"* cause agents to loop and burn tokens. Use narrow, screenshot-backed paths with explicit stop rules:

| Template | Goal | File |
|---|---|---|
| **01. Read-Only Smoke** | Verify device visibility & real screen capture before allowing taps | [`prompts/01-readonly-smoke.md`](./prompts/01-readonly-smoke.md) |
| **02. APK Version Regression** | Install test APK → open → check Settings version → save screenshot diff | [`prompts/02-apk-version-regression.md`](./prompts/02-apk-version-regression.md) |
| **03. Human-in-the-Loop Guardrails** | Reusable safety block: pause on logins, payments (`FLAG_SECURE`), permissions, or deletes | [`prompts/03-human-in-the-loop-guardrails.md`](./prompts/03-human-in-the-loop-guardrails.md) |

---

## 4. Minimal CLI Smoke Script

```bash
export PHONES_CLOUD_DEVICE_ID="dev_xxxxxxxxxxxxxxxx"
./scripts/apk-smoke-check.sh "https://example.com/path/to/your-test-build.apk"
```

See [`scripts/apk-smoke-check.sh`](./scripts/apk-smoke-check.sh).

---

## 5. Safety & Authorized Use Boundaries

- Only run automation on apps, builds, and test accounts you own or have explicit authorization to test.
- Never give AI agents access to your daily driver phone, real personal accounts, or payment credentials.
- Payment/password screens protected by Android `FLAG_SECURE` render black remotely by design — treat that as a hard stop for human review, not a bug.

---

## Community & Support

Have a mobile QA workflow you want to automate, or hit a snag configuring MCP with Claude Code / Codex / Cursor?  
Start a topic in **GitHub Discussions** or open an Issue — we read every one.

- License: [MIT](./LICENSE)
