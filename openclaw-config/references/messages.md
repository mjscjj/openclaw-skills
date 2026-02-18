# Messages Configuration Reference

All message configurations under `messages.*` are hot-reloadable (no restart needed).

## Response Prefix

Template for bot message prefixes:

```json5
{
  messages: {
    responsePrefix: "🦞",      // String or "auto"
    // Or use template variables:
    // responsePrefix: "[{model}] "
  }
}
```

**Template Variables:**

| Variable | Description | Example |
|----------|-------------|---------|
| `{model}` | Short model name | `claude-opus-4-6` |
| `{modelFull}` | Full model ID | `anthropic/claude-opus-4-6` |
| `{provider}` | Provider name | `anthropic` |
| `{thinkingLevel}` | Thinking level | `high`, `low`, `off` |
| `{identity.name}` | Agent name | `Clawd` |
| `{think}` | Alias for thinkingLevel | `high` |

**Per-Channel Overrides:**
```json5
{
  channels: {
    telegram: {
      responsePrefix: "🤖 ",
      accounts: {
        default: {
          responsePrefix: "🤖 [Bot] "
        }
      }
    }
  }
}
```

**Resolution Order** (most specific wins):
1. Account-level override
2. Channel-level override
3. Global `messages.responsePrefix`
4. `""` disables prefix (stops cascade)

## Ack Reaction

Reaction sent while processing:

```json5
{
  messages: {
    ackReaction: "👀",              // Emoji or ""
    ackReactionScope: "group-mentions",  // group-mentions | group-all | direct | all
    removeAckAfterReply: false      // Auto-remove after reply (Discord/Slack/Telegram/GChat)
  }
}
```

**Scope Options:**
- `group-mentions` (default): Only in groups when mentioned
- `group-all`: All group messages
- `direct`: Direct messages only
- `all`: All messages

**Defaults:**
- Uses agent's `identity.emoji` if set
- Falls back to `"👀"`
- Set `""` to disable

## Message Queue

Control how rapid messages are handled:

```json5
{
  messages: {
    queue: {
      mode: "collect",        // steer | followup | collect | steer-backlog | steer+backlog | queue | interrupt
      debounceMs: 1000,
      cap: 20,                // Max queued messages
      drop: "summarize",      // old | new | summarize
      byChannel: {
        whatsapp: "collect",
        telegram: "collect",
        discord: "steer"
      }
    }
  }
}
```

**Queue Modes:**

| Mode | Behavior |
|------|----------|
| `collect` | Batch messages into single agent turn |
| `steer` | Send steering message, batch rest |
| `steer-backlog` | Steer if backlog > 1 |
| `steer+backlog` | Steer always + backlog check |
| `followup` | Follow-up mode |
| `queue` | Queue sequentially |
| `interrupt` | Interrupt current with new |

**Drop Strategies:**
- `old`: Drop oldest messages
- `new`: Drop newest messages
- `summarize`: Summarize dropped messages

## Inbound Debounce

Batch rapid text-only messages:

```json5
{
  messages: {
    inbound: {
      debounceMs: 2000,       // 0 disables
      byChannel: {
        whatsapp: 5000,       // WhatsApp: 5 second debounce
        telegram: 1000,
        slack: 1500
      }
    }
  }
}
```

**Notes:**
- Media/attachments flush immediately
- Control commands bypass debouncing
- Same-sender messages only

## TTS (Text-to-Speech)

```json5
{
  messages: {
    tts: {
      auto: "always",         // off | always | inbound | tagged
      mode: "final",          // final | all
      provider: "elevenlabs", // elevenlabs | openai
      summaryModel: "openai/gpt-4.1-mini",
      modelOverrides: { enabled: true },
      maxTextLength: 4000,
      timeoutMs: 30000,
      prefsPath: "~/.openclaw/settings/tts.json",
      
      elevenlabs: {
        apiKey: "${ELEVENLABS_API_KEY}",
        baseUrl: "https://api.elevenlabs.io",
        voiceId: "voice_id",
        modelId: "eleven_multilingual_v2",
        seed: 42,
        applyTextNormalization: "auto",
        languageCode: "en",
        voiceSettings: {
          stability: 0.5,
          similarityBoost: 0.75,
          style: 0.0,
          useSpeakerBoost: true,
          speed: 1.0
        }
      },
      
      openai: {
        apiKey: "${OPENAI_API_KEY}",
        model: "gpt-4o-mini-tts",
        voice: "alloy"          // alloy | echo | fable | onyx | nova | shimmer
      }
    }
  }
}
```

**Auto Modes:**
- `off`: No auto-TTS
- `always`: TTS all responses
- `inbound`: TTS only inbound messages
- `tagged`: TTS only messages with `#tts` tag

**Per-Session Override:**
Users can use `/tts off|always|inbound|tagged` to override.

## Commands

Control chat command handling:

```json5
{
  commands: {
    native: "auto",           // Register native commands (auto | true | false)
    text: true,               // Parse /commands in messages
    bash: false,              // Allow ! (host shell)
    bashForegroundMs: 2000,
    config: false,            // Allow /config commands
    debug: false,             // Allow /debug commands
    restart: false,           // Allow /restart + gateway restart tool
    allowFrom: {
      "*": ["owner"],         // Global
      discord: ["user:123"],
      telegram: ["tg:123"]
    },
    useAccessGroups: true     // Respect access group policies
  }
}
```

**Per-Channel Overrides:**
```json5
{
  channels: {
    telegram: {
      commands: { native: true },
      customCommands: [
        { command: "status", description: "Show status" }
      ],
      configWrites: true        // Allow /config set|unset
    }
  }
}
```

**Note:** `bash: true` requires `tools.elevated.enabled` and sender in `tools.elevated.allowFrom`.

## Complete Example

```json5
{
  messages: {
    responsePrefix: "[{identity.name}] ",
    ackReaction: "👀",
    ackReactionScope: "group-mentions",
    removeAckAfterReply: true,
    
    queue: {
      mode: "collect",
      debounceMs: 1000,
      cap: 20,
      drop: "summarize"
    },
    
    inbound: {
      debounceMs: 2000,
      byChannel: {
        whatsapp: 5000
      }
    },
    
    tts: {
      auto: "tagged",
      provider: "elevenlabs",
      elevenlabs: {
        apiKey: "${ELEVENLABS_API_KEY}",
        voiceId: "EXAVITQu4vr4xnSDxMaL",
        modelId: "eleven_multilingual_v2"
      }
    }
  },
  
  commands: {
    native: "auto",
    text: true,
    config: true,
    allowFrom: {
      "*": ["owner"]
    }
  }
}
```
