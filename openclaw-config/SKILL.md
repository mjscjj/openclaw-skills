---
name: openclaw-config
description: Manage OpenClaw Gateway configuration (openclaw.json). Use when the user asks to change, update, view, or modify their OpenClaw configuration, including channels, agents, models, tools, session settings, cron jobs, or any other gateway settings.
---

# OpenClaw Configuration Manager

Manage OpenClaw Gateway configuration safely and correctly.

## Configuration File Location

- **Primary**: `~/.openclaw/openclaw.json` (JSON5 format - supports comments and trailing commas)
- **Environment override**: `OPENCLAW_CONFIG_PATH`

## Safety Rules

### ⚠️ CRITICAL - Read Before Any Changes

1. **ALWAYS read current config first** - Use `gateway config.get` to get current configuration
2. **Use config.patch for partial updates** - Never use config.apply unless replacing entire config
3. **Provide baseHash** - Required for both patch and apply operations
4. **Include sessionKey** - So gateway can ping back after restart
5. **Test after changes** - Run `openclaw gateway status` to verify

### What Requires Gateway Restart

| Category | Fields | Restart? |
|----------|--------|----------|
| Gateway server | `gateway.*` (port, bind, auth, tailscale, TLS) | **YES** |
| Infrastructure | `discovery`, `canvasHost`, `plugins` | **YES** |
| Channels | `channels.*` | No |
| Agents & Models | `agents.*`, `models.*` | No |
| Tools | `tools.*` | No |
| Sessions | `session.*` | No |
| Hooks/Cron | `hooks.*`, `cron.*` | No |

## Available Configuration Fields

### ✅ SAFE to Modify (Hot-reloadable)

**Channels** (`channels.*`)
- `channels.whatsapp.*` - WhatsApp settings (dmPolicy, allowFrom, groups)
- `channels.telegram.*` - Telegram bot (botToken, groups, streamMode)
- `channels.discord.*` - Discord bot (token, guilds, actions)
- `channels.slack.*` - Slack bot (botToken, appToken, channels)
- `channels.signal.*` - Signal settings
- `channels.imessage.*` - iMessage settings
- `channels.googlechat.*` - Google Chat settings

**Agents** (`agents.*`)
- `agents.defaults.workspace` - Workspace path
- `agents.defaults.model.primary` - Primary model
- `agents.defaults.model.fallbacks` - Fallback models
- `agents.defaults.models` - Model catalog with aliases
- `agents.defaults.heartbeat.*` - Heartbeat settings
- `agents.defaults.sandbox.*` - Docker sandbox config
- `agents.defaults.compaction.*` - Session compaction
- `agents.defaults.contextPruning.*` - Context pruning
- `agents.list` - Multi-agent definitions

**Tools** (`tools.*`)
- `tools.profile` - Tool profile (minimal/coding/messaging/full)
- `tools.allow` / `tools.deny` - Tool allow/deny lists
- `tools.elevated.*` - Elevated exec permissions
- `tools.web.search.*` - Web search config
- `tools.web.fetch.*` - Web fetch config
- `tools.media.*` - Media processing config

**Session** (`session.*`)
- `session.dmScope` - DM isolation level
- `session.reset.*` - Session reset policy
- `session.identityLinks` - Cross-channel identity mapping
- `session.sendPolicy` - Send policy rules

**Messages** (`messages.*`)
- `messages.responsePrefix` - Response prefix template
- `messages.ackReaction` - Ack reaction emoji
- `messages.queue.*` - Message queue settings
- `messages.tts.*` - Text-to-speech config

**Cron** (`cron.*`)
- `cron.enabled` - Enable cron jobs
- `cron.maxConcurrentRuns` - Max concurrent runs

**Hooks** (`hooks.*`)
- `hooks.enabled` - Enable webhooks
- `hooks.mappings` - Webhook route mappings

**Bindings** (`bindings`)
- Multi-agent routing rules

### ⚠️ REQUIRES RESTART (Use with caution)

**Gateway Core** (`gateway.*`)
- `gateway.port` - Server port
- `gateway.bind` - Bind mode (loopback/lan/all)
- `gateway.auth.token` / `gateway.auth.password` - Auth credentials
- `gateway.tailscale.*` - Tailscale config
- `gateway.tls.*` - TLS settings
- `gateway.reload.mode` - Reload behavior

### ❌ NEVER Modify Directly

- Runtime state files in `~/.openclaw/state/`
- Session files in `~/.openclaw/agents/*/sessions/`
- Credential files in `~/.openclaw/credentials/`

## Configuration Workflow

### Step 1: Read Current Config

```bash
openclaw gateway call config.get --params '{}'
```

Capture the `payload.hash` as `baseHash`.

### Step 2: Prepare Patch

JSON5 format (supports comments):
```json5
{
  agents: {
    defaults: {
      model: {
        primary: "anthropic/claude-sonnet-4-5"
      }
    }
  }
}
```

### Step 3: Apply Patch

```bash
openclaw gateway call config.patch --params '{
  "raw": "{ agents: { defaults: { model: { primary: \"anthropic/claude-sonnet-4-5\" } } } }",
  "baseHash": "<hash-from-step-1>",
  "sessionKey": "<current-session-key>"
}'
```

### Step 4: Verify

```bash
openclaw gateway status
openclaw doctor
```

## Common Configuration Tasks

### Change Primary Model
```json5
{ agents: { defaults: { model: { primary: "anthropic/claude-opus-4-6" } } } }
```

### Add Model Alias
```json5
{
  agents: {
    defaults: {
      models: {
        "anthropic/claude-opus-4-6": { alias: "Opus" },
        "openai/gpt-5.2": { alias: "GPT" }
      }
    }
  }
}
```

### Set Up Heartbeat
```json5
{
  agents: {
    defaults: {
      heartbeat: {
        every: "30m",
        target: "last",
        prompt: "Check emails and calendar"
      }
    }
  }
}
```

### Configure Channel DM Policy
```json5
{
  channels: {
    telegram: {
      dmPolicy: "allowlist",  // pairing | allowlist | open | disabled
      allowFrom: ["tg:123456789"]
    }
  }
}
```

### Enable/Disable Tools
```json5
{
  tools: {
    profile: "coding",  // minimal | coding | messaging | full
    allow: ["browser", "web_search"],
    deny: ["canvas"]
  }
}
```

### Multi-Agent Setup
```json5
{
  agents: {
    list: [
      { id: "personal", default: true, workspace: "~/.openclaw/workspace-personal" },
      { id: "work", workspace: "~/.openclaw/workspace-work" }
    ]
  },
  bindings: [
    { agentId: "personal", match: { channel: "whatsapp", accountId: "personal" } },
    { agentId: "work", match: { channel: "whatsapp", accountId: "work" } }
  ]
}
```

## Reference Documentation

For detailed field descriptions and examples, see:

- [references/channels.md](references/channels.md) - All channel configuration options
- [references/agents.md](references/agents.md) - Agent and model configuration
- [references/tools.md](references/tools.md) - Tool profiles and permissions
- [references/session.md](references/session.md) - Session management settings
- [references/gateway.md](references/gateway.md) - Gateway server settings (restart required)

## External Documentation

For the latest complete reference:
- https://docs.openclaw.ai/gateway/configuration-reference

## Troubleshooting

### Config Validation Failed
```bash
openclaw doctor          # Check issues
openclaw doctor --fix    # Auto-fix issues
```

### Gateway Won't Start After Changes
1. Check config syntax: `openclaw doctor`
2. Restore from backup if available
3. Use `openclaw gateway --allow-unconfigured` to start with defaults

### Hot Reload Not Working
- Check `gateway.reload.mode` is not `off`
- Verify file watcher has permissions
- Restart gateway: `openclaw gateway restart`
