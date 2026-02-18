# Tools Configuration Reference

All tool configurations under `tools.*` are hot-reloadable (no restart needed).

## Tool Profiles

Set a base allowlist before `tools.allow`/`tools.deny`:

| Profile | Included Tools |
|---------|----------------|
| `minimal` | `session_status` only |
| `coding` | `group:fs`, `group:runtime`, `group:sessions`, `group:memory`, `image` |
| `messaging` | `group:messaging`, `group:sessions` |
| `full` | No restrictions (default) |

## Tool Groups

| Group | Tools |
|-------|-------|
| `group:runtime` | `exec`, `process` (`bash` = alias for `exec`) |
| `group:fs` | `read`, `write`, `edit`, `apply_patch` |
| `group:sessions` | `sessions_list`, `sessions_history`, `sessions_send`, `sessions_spawn`, `session_status` |
| `group:memory` | `memory_search`, `memory_get` |
| `group:web` | `web_search`, `web_fetch` |
| `group:ui` | `browser`, `canvas` |
| `group:automation` | `cron`, `gateway` |
| `group:messaging` | `message` |
| `group:nodes` | `nodes` |
| `group:openclaw` | All built-in tools |

## Basic Tool Policy

```json5
{
  tools: {
    profile: "coding",
    allow: ["browser", "web_search", "canvas"],
    deny: ["gateway", "cron"]  // deny wins over allow
  }
}
```

**Rules:**
- Case-insensitive matching
- `*` wildcard supported (e.g., `web_*`)
- `deny` always wins over `allow`
- Applied even when sandbox is off

## Per-Provider Tool Restrictions

```json5
{
  tools: {
    profile: "coding",
    byProvider: {
      "google/gemini-3-pro-preview": {
        profile: "minimal"  // Use minimal profile for this model
      },
      "openai/gpt-5.2": {
        allow: ["group:fs", "sessions_list"],
        deny: ["exec", "browser"]
      }
    }
  }
}
```

**Precedence:** Base profile → Provider profile → allow/deny

## Elevated Execution (`tools.elevated`)

Controls host-level exec access (bypasses sandbox):

```json5
{
  tools: {
    elevated: {
      enabled: true,  // true | false
      allowFrom: {
        whatsapp: ["+15555550123"],
        telegram: ["tg:123456789"],
        discord: ["user:123456789", "username"],
        slack: ["U123"]
      }
    }
  }
}
```

**Notes:**
- Per-agent override can only further restrict (not expand)
- `/elevated on|off|ask|full` stores state per session
- Requires `tools.elevated.enabled: true` globally

## Exec Tool Settings (`tools.exec`)

```json5
{
  tools: {
    exec: {
      backgroundMs: 10000,      // Auto-background after this duration
      timeoutSec: 1800,         // Max execution time
      cleanupMs: 1800000,       // Cleanup old sessions after
      notifyOnExit: true,       // Notify when background process exits
      notifyOnExitEmptySuccess: false,
      applyPatch: {
        enabled: false,         // Allow AI to apply patches
        allowModels: ["gpt-5.2", "claude-opus-4-6"]
      }
    }
  }
}
```

## Loop Detection (`tools.loopDetection`)

**Disabled by default.** Enable to detect tool-call loops:

```json5
{
  tools: {
    loopDetection: {
      enabled: true,
      historySize: 30,
      warningThreshold: 10,
      criticalThreshold: 20,
      globalCircuitBreakerThreshold: 30,
      detectors: {
        genericRepeat: true,      // Same tool+args repeated
        knownPollNoProgress: true, // Known poll patterns
        pingPong: true            // Alternating patterns
      }
    }
  }
}
```

## Web Tools (`tools.web`)

### Web Search

```json5
{
  tools: {
    web: {
      search: {
        enabled: true,
        apiKey: "brave_api_key",  // Or BRAVE_API_KEY env
        maxResults: 5,
        timeoutSeconds: 30,
        cacheTtlMinutes: 15
      }
    }
  }
}
```

### Web Fetch

```json5
{
  tools: {
    web: {
      fetch: {
        enabled: true,
        maxChars: 50000,
        maxCharsCap: 50000,
        timeoutSeconds: 30,
        cacheTtlMinutes: 15,
        userAgent: "custom-user-agent"
      }
    }
  }
}
```

## Media Tools (`tools.media`)

Configures image/audio/video understanding:

```json5
{
  tools: {
    media: {
      concurrency: 2,
      audio: {
        enabled: true,
        maxBytes: 20971520,  // 20MB
        scope: {
          default: "deny",
          rules: [
            { action: "allow", match: { chatType: "direct" } },
            { action: "deny", match: { chatType: "group" } }
          ]
        },
        models: [
          {
            provider: "openai",
            model: "gpt-4o-mini-transcribe"
          },
          {
            type: "cli",
            command: "whisper",
            args: ["--model", "base", "{{MediaPath}}"]
          }
        ]
      },
      video: {
        enabled: true,
        maxBytes: 52428800,  // 50MB
        models: [
          {
            provider: "google",
            model: "gemini-3-flash-preview"
          }
        ]
      }
    }
  }
}
```

### Media Model Entry Types

**Provider Entry:**
```json5
{
  provider: "openai",      // openai, anthropic, google, groq, etc.
  model: "gpt-4o",         // Model ID
  profile: "default",      // Auth profile
  capabilities: ["image", "audio", "video"]
}
```

**CLI Entry:**
```json5
{
  type: "cli",
  command: "whisper",
  args: ["--model", "base", "{{MediaPath}}"],
  capabilities: ["audio"]
}
```

**Template Variables:**
- `{{MediaPath}}` - Path to media file
- `{{Prompt}}` - User prompt
- `{{MaxChars}}` - Character limit

**Default Capabilities:**
- `openai`/`anthropic`/`minimax` → image
- `google` → image+audio+video
- `groq` → audio

## Agent-to-Agent Communication (`tools.agentToAgent`)

```json5
{
  tools: {
    agentToAgent: {
      enabled: true,
      requireExplicitAllow: true,
      allowedAgents: ["*"],  // Or ["agent1", "agent2"]
      maxPingPongTurns: 5
    }
  }
}
```

## Sandbox Tool Restrictions (`tools.sandbox`)

Restrict available tools when running in Docker sandbox:

```json5
{
  tools: {
    sandbox: {
      tools: {
        allow: [
          "exec",
          "process",
          "read",
          "write",
          "edit",
          "apply_patch"
        ],
        deny: [
          "browser",
          "canvas",
          "nodes",
          "cron",
          "discord",
          "gateway"
        ]
      }
    }
  }
}
```

## Complete Example

```json5
{
  tools: {
    profile: "coding",
    allow: ["group:web", "group:ui"],
    deny: ["gateway.config.apply"],  // Block full config replacement
    
    elevated: {
      enabled: true,
      allowFrom: {
        whatsapp: ["+15555550123"]
      }
    },
    
    exec: {
      backgroundMs: 5000,
      timeoutSec: 600
    },
    
    web: {
      search: {
        enabled: true,
        maxResults: 10
      },
      fetch: {
        enabled: true,
        maxChars: 30000
      }
    },
    
    media: {
      audio: {
        enabled: true,
        models: [
          { provider: "openai", model: "gpt-4o-mini-transcribe" }
        ]
      }
    }
  }
}
```
