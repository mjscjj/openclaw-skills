# Agents Configuration Reference

All agent configurations under `agents.*` are hot-reloadable (no restart needed).

## Agent Defaults (`agents.defaults`)

### Workspace & Paths

| Field | Default | Description |
|-------|---------|-------------|
| `workspace` | `~/.openclaw/workspace` | Agent workspace directory |
| `repoRoot` | auto-detected | Repository root for git context |
| `skipBootstrap` | false | Skip creating bootstrap files |
| `bootstrapMaxChars` | 20000 | Max chars per bootstrap file |
| `bootstrapTotalMaxChars` | 150000 | Max total bootstrap chars |

### Model Configuration

```json5
{
  agents: {
    defaults: {
      model: {
        primary: "anthropic/claude-sonnet-4-5",
        fallbacks: ["openai/gpt-5.2", "google/gemini-3-pro-preview"]
      },
      models: {
        "anthropic/claude-opus-4-6": {
          alias: "Opus",
          params: { temperature: 0.7, maxTokens: 4096 }
        },
        "openai/gpt-5.2": { alias: "GPT" },
        "google/gemini-3-pro-preview": { alias: "Gemini" }
      },
      imageModel: {
        primary: "openrouter/qwen/qwen-2.5-vl-72b-instruct:free",
        fallbacks: ["openrouter/google/gemini-2.0-flash-vision:free"]
      },
      thinkingDefault: "low",      // off | low | medium | high
      verboseDefault: "off",       // off | on
      elevatedDefault: "on",       // on | off | ask
      timeoutSeconds: 600,
      mediaMaxMb: 5,
      contextTokens: 200000,
      maxConcurrent: 3
    }
  }
}
```

**Built-in Aliases:**
| Alias | Model |
|-------|-------|
| `opus` | `anthropic/claude-opus-4-6` |
| `sonnet` | `anthropic/claude-sonnet-4-5` |
| `gpt` | `openai/gpt-5.2` |
| `gpt-mini` | `openai/gpt-5-mini` |
| `gemini` | `google/gemini-3-pro-preview` |
| `gemini-flash` | `google/gemini-3-flash-preview` |

### Image Processing

```json5
{
  agents: {
    defaults: {
      imageMaxDimensionPx: 1200  // Max pixel size for longest image side
    }
  }
}
```

Lower values reduce vision-token usage. Higher values preserve more detail.

### Heartbeat Configuration

```json5
{
  agents: {
    defaults: {
      heartbeat: {
        every: "30m",              // Duration: 0m disables
        model: "openai/gpt-5.2-mini",
        includeReasoning: false,
        session: "main",
        to: "+15555550123",       // Target for notifications
        target: "last",            // last | whatsapp | telegram | discord | none
        prompt: "Read HEARTBEAT.md if it exists...",
        ackMaxChars: 300,
        suppressToolErrorWarnings: false
      }
    }
  }
}
```

### Compaction Settings

```json5
{
  agents: {
    defaults: {
      compaction: {
        mode: "safeguard",         // default | safeguard
        reserveTokensFloor: 24000,
        memoryFlush: {
          enabled: true,
          softThresholdTokens: 6000,
          systemPrompt: "Session nearing compaction. Store durable memories now.",
          prompt: "Write notes to memory/YYYY-MM-DD.md; reply NO_REPLY if nothing to store."
        }
      }
    }
  }
}
```

### Context Pruning

```json5
{
  agents: {
    defaults: {
      contextPruning: {
        mode: "cache-ttl",         // off | cache-ttl
        ttl: "1h",
        keepLastAssistants: 3,
        softTrimRatio: 0.3,
        hardClearRatio: 0.5,
        minPrunableToolChars: 50000,
        softTrim: {
          maxChars: 4000,
          headChars: 1500,
          tailChars: 1500
        },
        hardClear: {
          enabled: true,
          placeholder: "[Old tool result content cleared]"
        },
        tools: {
          deny: ["browser", "canvas"]  // Never prune these tools
        }
      }
    }
  }
}
```

### Block Streaming

```json5
{
  agents: {
    defaults: {
      blockStreamingDefault: "off",     // on | off
      blockStreamingBreak: "text_end",  // text_end | message_end
      blockStreamingChunk: {
        minChars: 800,
        maxChars: 1200
      },
      blockStreamingCoalesce: {
        idleMs: 1000
      },
      humanDelay: {
        mode: "natural"  // off | natural | custom
        // For custom: minMs: 500, maxMs: 2000
      }
    }
  }
}
```

### Typing Indicators

```json5
{
  agents: {
    defaults: {
      typingMode: "instant",      // never | instant | thinking | message
      typingIntervalSeconds: 6
    }
  }
}
```

### Timezone & Format

```json5
{
  agents: {
    defaults: {
      userTimezone: "America/Chicago",
      timeFormat: "auto"          // auto | 12 | 24
    }
  }
}
```

### CLI Backends (Fallback)

```json5
{
  agents: {
    defaults: {
      cliBackends: {
        "claude-cli": {
          command: "/opt/homebrew/bin/claude"
        },
        "custom-cli": {
          command: "my-cli",
          args: ["--json"],
          output: "json",
          modelArg: "--model",
          sessionArg: "--session",
          sessionMode: "existing",
          systemPromptArg: "--system",
          imageArg: "--image"
        }
      }
    }
  }
}
```

## Sandbox Configuration (`agents.defaults.sandbox`)

```json5
{
  agents: {
    defaults: {
      sandbox: {
        mode: "non-main",          // off | non-main | all
        scope: "agent",            // session | agent | shared
        workspaceAccess: "none",   // none | ro | rw
        workspaceRoot: "~/.openclaw/sandboxes",
        docker: {
          image: "openclaw-sandbox:bookworm-slim",
          containerPrefix: "openclaw-sbx-",
          workdir: "/workspace",
          readOnlyRoot: true,
          tmpfs: ["/tmp", "/var/tmp", "/run"],
          network: "none",           // none | bridge | host
          user: "1000:1000",
          capDrop: ["ALL"],
          env: { LANG: "C.UTF-8" },
          setupCommand: "apt-get update && apt-get install -y git curl",
          pidsLimit: 256,
          memory: "1g",
          memorySwap: "2g",
          cpus: 1,
          ulimits: {
            nofile: { soft: 1024, hard: 2048 },
            nproc: 256
          },
          seccompProfile: "/path/to/seccomp.json",
          apparmorProfile: "openclaw-sandbox",
          dns: ["1.1.1.1", "8.8.8.8"],
          extraHosts: ["internal.service:10.0.0.5"],
          binds: ["/home/user/source:/source:rw"]
        },
        browser: {
          enabled: false,
          image: "openclaw-sandbox-browser:bookworm-slim",
          cdpPort: 9222,
          vncPort: 5900,
          noVncPort: 6080,
          headless: false,
          enableNoVnc: true,
          allowHostControl: false,
          autoStart: true,
          autoStartTimeoutMs: 12000,
          binds: []
        },
        prune: {
          idleHours: 24,
          maxAgeDays: 7
        }
      }
    }
  }
}
```

**Workspace Access Modes:**
- `none`: Sandbox workspace only
- `ro`: Agent workspace mounted read-only at `/agent`
- `rw`: Agent workspace mounted at `/workspace`

## Multi-Agent List (`agents.list`)

```json5
{
  agents: {
    list: [
      {
        id: "main",
        default: true,
        name: "Main Agent",
        workspace: "~/.openclaw/workspace",
        agentDir: "~/.openclaw/agents/main/agent",
        model: "anthropic/claude-opus-4-6",  // Or { primary, fallbacks }
        identity: {
          name: "Clawd",
          theme: "helpful assistant",
          emoji: "🦞",
          avatar: "avatars/clawd.png"
        },
        groupChat: {
          mentionPatterns: ["@openclaw", "hey clawd"]
        },
        sandbox: { mode: "off" },
        subagents: {
          allowAgents: ["*"]  // Or ["agent1", "agent2"]
        },
        tools: {
          profile: "coding",
          allow: ["browser"],
          deny: ["canvas"],
          elevated: { enabled: true }
        },
        heartbeat: {
          every: "1h",
          target: "telegram"
        },
        humanDelay: { mode: "natural" }
      }
    ]
  }
}
```

## Per-Agent Overrides

Any field in `agents.defaults` can be overridden per-agent in `agents.list[]`:

| Field | Override Behavior |
|-------|-------------------|
| `model` | String overrides `primary`; object overrides both |
| `tools.allow` / `tools.deny` | Merged with defaults |
| `tools.elevated` | Can only further restrict (not expand) |
| `sandbox` | Fully replace default sandbox config |
| `heartbeat` | Fully replace default heartbeat config |

## Bindings (Multi-Agent Routing)

```json5
{
  bindings: [
    {
      agentId: "home",
      match: {
        channel: "whatsapp",
        accountId: "personal"  // Optional
      }
    },
    {
      agentId: "work",
      match: {
        channel: "discord",
        guildId: "123456789"
      }
    },
    {
      agentId: "support",
      match: {
        channel: "telegram",
        peer: { kind: "group", id: "-1001234567890" }
      }
    }
  ]
}
```

**Match Fields:**
- `channel` (required): `whatsapp`, `telegram`, `discord`, `slack`, etc.
- `accountId`: Account identifier (use `*` for any)
- `peer`: `{ kind: "direct"|"group"|"channel", id: string }`
- `guildId`: Discord guild/server ID
- `teamId`: MS Teams team ID

**Match Priority (highest first):**
1. `match.peer`
2. `match.guildId`
3. `match.teamId`
4. `match.accountId` (exact)
5. `match.accountId: "*"`
6. Default agent
