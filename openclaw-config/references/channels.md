# Channels Configuration Reference

All channel configurations under `channels.*` are hot-reloadable (no restart needed).

## Common Channel Fields

Every channel supports these fields:

| Field | Type | Description |
|-------|------|-------------|
| `enabled` | boolean | Enable/disable the channel |
| `dmPolicy` | string | `pairing` (default), `allowlist`, `open`, `disabled` |
| `allowFrom` | string[] | Allowed sender IDs (required for `allowlist`/`open`) |
| `groupPolicy` | string | `allowlist` (default), `open`, `disabled` |
| `groupAllowFrom` | string[] | Allowed groups/spaces |
| `historyLimit` | number | Max messages to load from history |
| `mediaMaxMb` | number | Max media file size in MB |
| `textChunkLimit` | number | Max characters per message chunk |
| `chunkMode` | string | `length` (default) or `newline` |

## WhatsApp (`channels.whatsapp`)

```json5
{
  channels: {
    whatsapp: {
      dmPolicy: "pairing",
      allowFrom: ["+15555550123"],
      textChunkLimit: 4000,
      chunkMode: "length",
      mediaMaxMb: 50,
      sendReadReceipts: true,
      groups: {
        "*": { requireMention: true },
        "group-id": { requireMention: false }
      },
      // Multi-account support
      accounts: {
        default: {},
        personal: {},
        biz: {}
      }
    }
  },
  web: {
    enabled: true,
    heartbeatSeconds: 60,
    reconnect: {
      initialMs: 2000,
      maxMs: 120000,
      factor: 1.4,
      jitter: 0.2
    }
  }
}
```

## Telegram (`channels.telegram`)

```json5
{
  channels: {
    telegram: {
      enabled: true,
      botToken: "123456:ABC...",
      dmPolicy: "pairing",
      allowFrom: ["tg:123456789"],
      groups: {
        "*": { requireMention: true },
        "-1001234567890": {
          allowFrom: ["@admin"],
          systemPrompt: "Keep answers brief.",
          topics: {
            "99": { requireMention: false }
          }
        }
      },
      customCommands: [
        { command: "backup", description: "Git backup" }
      ],
      historyLimit: 50,
      replyToMode: "first",  // off | first | all
      linkPreview: true,
      streamMode: "partial",  // off | partial | block
      draftChunk: {
        minChars: 200,
        maxChars: 800,
        breakPreference: "paragraph"  // paragraph | newline | sentence
      },
      actions: { reactions: true, sendMessage: true },
      reactionNotifications: "own",  // off | own | all
      mediaMaxMb: 5,
      configWrites: true,  // Allow /config commands
      // Multi-account
      accounts: {
        default: { botToken: "..." },
        alerts: { botToken: "..." }
      }
    }
  }
}
```

## Discord (`channels.discord`)

```json5
{
  channels: {
    discord: {
      enabled: true,
      token: "your-bot-token",
      mediaMaxMb: 8,
      allowBots: false,
      actions: {
        reactions: true,
        stickers: true,
        polls: true,
        permissions: true,
        messages: true,
        threads: true,
        pins: true,
        memberInfo: true,
        roleInfo: true,
        roles: false,
        channelInfo: true,
        voiceStatus: true,
        events: true,
        moderation: false
      },
      replyToMode: "off",
      dmPolicy: "pairing",
      allowFrom: ["1234567890", "username"],
      dm: {
        enabled: true,
        groupEnabled: false,
        groupChannels: ["openclaw-dm"]
      },
      guilds: {
        "123456789012345678": {
          slug: "server-name",
          requireMention: false,
          reactionNotifications: "own",
          users: ["987654321098765432"],
          channels: {
            general: { allow: true },
            help: {
              allow: true,
              requireMention: true,
              skills: ["docs"],
              systemPrompt: "Short answers only."
            }
          }
        }
      },
      historyLimit: 20,
      textChunkLimit: 2000,
      chunkMode: "length",
      maxLinesPerMessage: 17,
      ui: {
        components: {
          accentColor: "#5865F2"
        }
      }
    }
  }
}
```

## Slack (`channels.slack`)

```json5
{
  channels: {
    slack: {
      enabled: true,
      botToken: "xoxb-...",
      appToken: "xapp-...",  // For socket mode
      signingSecret: "...",   // For HTTP mode
      dmPolicy: "pairing",
      allowFrom: ["U123", "U456"],
      dm: {
        enabled: true,
        groupEnabled: false
      },
      channels: {
        C123: { allow: true, requireMention: true },
        "#general": {
          allow: true,
          requireMention: true,
          users: ["U123"],
          skills: ["docs"]
        }
      },
      historyLimit: 50,
      allowBots: false,
      reactionNotifications: "own",
      replyToMode: "off",
      thread: {
        historyScope: "thread",  // thread | channel
        inheritParent: false
      },
      actions: {
        reactions: true,
        messages: true,
        pins: true,
        memberInfo: true,
        emojiList: true
      },
      slashCommand: {
        enabled: true,
        name: "openclaw",
        ephemeral: true
      },
      textChunkLimit: 4000,
      configWrites: true
    }
  }
}
```

## Signal (`channels.signal`)

```json5
{
  channels: {
    signal: {
      reactionNotifications: "own",  // off | own | all | allowlist
      reactionAllowlist: ["+15551234567"],
      historyLimit: 50
    }
  }
}
```

## iMessage (`channels.imessage`)

```json5
{
  channels: {
    imessage: {
      enabled: true,
      cliPath: "imsg",
      dbPath: "~/Library/Messages/chat.db",
      remoteHost: "user@gateway-host",  // For SSH forwarding
      dmPolicy: "pairing",
      allowFrom: ["+15555550123", "user@example.com", "chat_id:123"],
      historyLimit: 50,
      includeAttachments: false,
      mediaMaxMb: 16,
      service: "auto",
      region: "US"
    }
  }
}
```

## Google Chat (`channels.googlechat`)

```json5
{
  channels: {
    googlechat: {
      enabled: true,
      serviceAccountFile: "/path/to/service-account.json",
      audienceType: "app-url",
      audience: "https://gateway.example.com/googlechat",
      webhookPath: "/googlechat",
      botUser: "users/1234567890",
      dm: {
        enabled: true,
        policy: "pairing",
        allowFrom: ["users/1234567890"]
      },
      groupPolicy: "allowlist",
      groups: {
        "spaces/AAAA": { allow: true, requireMention: true }
      },
      actions: { reactions: true },
      typingIndicator: "message",
      mediaMaxMb: 20
    }
  }
}
```

## DM Policies Explained

| Policy | Behavior |
|--------|----------|
| `pairing` (default) | Unknown senders get a one-time pairing code; owner must approve |
| `allowlist` | Only senders in `allowFrom` list can message |
| `open` | Allow all inbound DMs (requires `allowFrom: ["*"]`) |
| `disabled` | Ignore all DMs |

## Group Chat Mention Gating

Group messages default to **require mention**. Configure patterns:

```json5
{
  agents: {
    list: [{
      id: "main",
      groupChat: {
        mentionPatterns: ["@openclaw", "openclaw", "hey bot"]
      }
    }]
  },
  channels: {
    telegram: {
      groups: { "*": { requireMention: true } }
    }
  }
}
```

## Per-Account Overrides

All channels support multi-account configuration:

```json5
{
  channels: {
    telegram: {
      accounts: {
        default: {
          name: "Primary Bot",
          botToken: "...",
          // Override any channel setting
          dmPolicy: "allowlist",
          historyLimit: 100
        }
      }
    }
  }
}
```
