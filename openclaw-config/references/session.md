# Session Configuration Reference

All session configurations under `session.*` are hot-reloadable (no restart needed).

## Session Scope

```json5
{
  session: {
    scope: "per-sender",
    dmScope: "per-channel-peer"  // main | per-peer | per-channel-peer | per-account-channel-peer
  }
}
```

**DM Scope Options:**

| Value | Behavior |
|-------|----------|
| `main` | All DMs share the main session |
| `per-peer` | Isolate by sender ID across channels |
| `per-channel-peer` | Isolate per channel + sender (recommended for multi-user) |
| `per-account-channel-peer` | Isolate per account + channel + sender (recommended for multi-account) |

## Session Reset

```json5
{
  session: {
    reset: {
      mode: "daily",        // daily | idle
      atHour: 4,            // For daily mode: 0-23
      idleMinutes: 120      // For idle mode
    },
    resetByType: {
      direct: { mode: "idle", idleMinutes: 240 },
      group: { mode: "idle", idleMinutes: 120 },
      thread: { mode: "daily", atHour: 4 }
    },
    resetTriggers: ["/new", "/reset"]
  }
}
```

**Reset Modes:**
- `daily`: Reset at specific hour (local time)
- `idle`: Reset after idle period
- When both configured, whichever expires first wins

**Reset Types:**
- `direct` (or `dm`): Direct messages
- `group`: Group chats
- `thread`: Threaded conversations

## Identity Links

Cross-channel identity mapping for shared sessions:

```json5
{
  session: {
    identityLinks: {
      alice: [
        "telegram:123456789",
        "discord:987654321012345678",
        "whatsapp:+15555550123"
      ],
      bob: [
        "telegram:987654321",
        "signal:+15555550987"
      ]
    }
  }
}
```

## Send Policy

Control where agents can send messages:

```json5
{
  session: {
    sendPolicy: {
      rules: [
        {
          action: "deny",
          match: {
            channel: "discord",
            chatType: "group"
          }
        },
        {
          action: "allow",
          match: {
            channel: "whatsapp",
            keyPrefix: "dm:"
          }
        }
      ],
      default: "allow"
    }
  }
}
```

**Match Fields:**
- `channel`: Provider name
- `chatType`: `direct` | `group` | `channel` (legacy: `dm`)
- `keyPrefix`: Session key prefix
- `rawKeyPrefix`: Raw session key prefix

**Rule Precedence:** First matching rule wins. If no rules match, use `default`.

## Session Storage

```json5
{
  session: {
    store: "~/.openclaw/agents/{agentId}/sessions/sessions.json",
    mainKey: "main"  // Legacy: always "main" now
  }
}
```

**Template Variables:**
- `{agentId}` - Replaced with agent ID

## Session Maintenance

```json5
{
  session: {
    maintenance: {
      mode: "warn",           // warn | enforce
      pruneAfter: "30d",
      maxEntries: 500,
      rotateBytes: "10mb"
    }
  }
}
```

**Modes:**
- `warn`: Warn active session on eviction
- `enforce`: Apply pruning and rotation automatically

## Agent-to-Agent Communication

```json5
{
  session: {
    agentToAgent: {
      maxPingPongTurns: 5     // Limit back-and-forth between agents
    }
  }
}
```

## Complete Example

```json5
{
  session: {
    dmScope: "per-channel-peer",
    
    identityLinks: {
      owner: [
        "telegram:8333596912",
        "whatsapp:+8333596912"
      ]
    },
    
    reset: {
      mode: "daily",
      atHour: 4,
      idleMinutes: 120
    },
    
    resetByType: {
      direct: { mode: "idle", idleMinutes: 240 },
      group: { mode: "idle", idleMinutes: 60 },
      thread: { mode: "daily", atHour: 2 }
    },
    
    sendPolicy: {
      rules: [
        { action: "deny", match: { chatType: "group", channel: "discord" } }
      ],
      default: "allow"
    },
    
    maintenance: {
      mode: "enforce",
      pruneAfter: "7d",
      maxEntries: 200
    }
  }
}
```
