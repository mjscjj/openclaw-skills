# Cron & Hooks Configuration Reference

Both `cron.*` and `hooks.*` are hot-reloadable (no restart needed).

## Cron Jobs (`cron`)

```json5
{
  cron: {
    enabled: true,
    maxConcurrentRuns: 2,
    sessionRetention: "24h",
    jobs: [
      {
        name: "Daily backup",
        schedule: { kind: "cron", expr: "0 2 * * *", tz: "America/New_York" },
        payload: {
          kind: "agentTurn",
          message: "Run daily backup"
        },
        sessionTarget: "isolated",
        enabled: true,
        notify: true
      }
    ]
  }
}
```

### Cron Settings

| Field | Default | Description |
|-------|---------|-------------|
| `enabled` | true | Enable cron scheduler |
| `maxConcurrentRuns` | 2 | Max parallel job runs |
| `sessionRetention` | "24h" | How long to keep job sessions |

### Schedule Types

**Cron Expression:**
```json5
{
  schedule: {
    kind: "cron",
    expr: "0 9 * * MON",    // Every Monday at 9am
    tz: "America/New_York"   // Optional timezone
  }
}
```

**Interval:**
```json5
{
  schedule: {
    kind: "every",
    everyMs: 3600000,        // Every hour
    anchorMs: 1703275200000   // Optional start time
  }
}
```

**One-time:**
```json5
{
  schedule: {
    kind: "at",
    at: "2026-12-25T09:00:00Z"
  }
}
```

### Payload Types

**Agent Turn** (isolated session):
```json5
{
  payload: {
    kind: "agentTurn",
    message: "Check emails and summarize",
    model: "openai/gpt-5.2-mini",  // Optional
    thinking: "low",                 // Optional
    timeoutSeconds: 300              // Optional
  }
}
```

**System Event** (main session):
```json5
{
  payload: {
    kind: "systemEvent",
    text: "[System] Daily check-in"
  },
  sessionTarget: "main"  // Required for systemEvent
}
```

### Delivery Settings (Isolated Sessions)

```json5
{
  delivery: {
    mode: "announce",      // none | announce
    channel: "telegram",
    to: "8333596912",
    bestEffort: true
  }
}
```

**Notes:**
- `notify: true` for user-facing reminders (webhook notification)
- Default for `agentTurn`: `announce` mode
- Use `delivery` to specify channel/recipient

### Job Constraints

- `sessionTarget="main"` requires `payload.kind="systemEvent"`
- `sessionTarget="isolated"` requires `payload.kind="agentTurn"`

## Webhooks (`hooks`)

Enable HTTP webhook endpoints:

```json5
{
  hooks: {
    enabled: true,
    token: "shared-secret",      // Auth token for webhooks
    path: "/hooks",              // Base path (default: /hooks)
    defaultSessionKey: "hook:ingress",
    allowRequestSessionKey: false,
    allowedSessionKeyPrefixes: ["hook:", "webhook:"],
    
    mappings: [
      {
        match: { path: "gmail" },
        action: "agent",
        agentId: "main",
        deliver: true,
        sessionKey: "hook:gmail"
      },
      {
        match: { path: "github", method: "POST" },
        action: "agent",
        agentId: "dev",
        systemPrompt: "Process GitHub webhook"
      },
      {
        match: { path: "alert" },
        action: "notify",
        channel: "telegram",
        target: "8333596912"
      }
    ]
  }
}
```

### Hook Settings

| Field | Default | Description |
|-------|---------|-------------|
| `enabled` | false | Enable webhook server |
| `token` | - | Secret for webhook auth |
| `path` | "/hooks" | URL path prefix |
| `defaultSessionKey` | - | Default session for incoming hooks |
| `allowRequestSessionKey` | false | Allow client to specify session |
| `allowedSessionKeyPrefixes` | [] | Allowed session key prefixes |

### Match Rules

```json5
{
  match: {
    path: "gmail",           // Path segment after base
    method: "POST",          // HTTP method (optional)
    headers: {               // Header matching (optional)
      "x-source": "gmail"
    }
  }
}
```

### Actions

**Agent Action:**
```json5
{
  action: "agent",
  agentId: "main",           // Target agent
  sessionKey: "hook:gmail",  // Session key (optional)
  systemPrompt: "...",       // Override system prompt (optional)
  deliver: true              // Deliver response back (optional)
}
```

**Notify Action:**
```json5
{
  action: "notify",
  channel: "telegram",       // telegram | discord | slack | whatsapp
  target: "8333596912",      // Recipient
  text: "Alert received"     // Optional override text
}
```

### Gmail Integration Example

```json5
{
  hooks: {
    enabled: true,
    token: "${WEBHOOK_TOKEN}",
    mappings: [
      {
        match: { path: "gmail" },
        action: "agent",
        agentId: "main",
        systemPrompt: "Process this Gmail notification",
        deliver: true
      }
    ]
  }
}
```

Use Gmail's webhook to POST to: `https://your-gateway/hooks/gmail`

## Complete Example

```json5
{
  cron: {
    enabled: true,
    maxConcurrentRuns: 3,
    sessionRetention: "12h",
    jobs: [
      {
        name: "Morning summary",
        schedule: { kind: "cron", expr: "0 8 * * *", tz: "Asia/Shanghai" },
        payload: {
          kind: "agentTurn",
          message: "Check calendar and emails for today"
        },
        sessionTarget: "isolated",
        notify: true,
        delivery: {
          mode: "announce",
          channel: "telegram",
          to: "8333596912"
        }
      },
      {
        name: "Health check",
        schedule: { kind: "every", everyMs: 3600000 },
        payload: {
          kind: "agentTurn",
          message: "Run system health check",
          timeoutSeconds: 60
        },
        sessionTarget: "isolated"
      }
    ]
  },
  
  hooks: {
    enabled: true,
    token: "${WEBHOOK_SECRET}",
    path: "/webhooks",
    allowedSessionKeyPrefixes: ["hook:", "integration:"],
    mappings: [
      {
        match: { path: "stripe" },
        action: "agent",
        agentId: "billing",
        sessionKey: "hook:stripe"
      },
      {
        match: { path: "ping" },
        action: "notify",
        channel: "telegram",
        target: "8333596912"
      }
    ]
  }
}
```
