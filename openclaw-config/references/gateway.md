# Gateway Configuration Reference

⚠️ **WARNING**: All `gateway.*` fields require a **Gateway restart** to take effect.

Use with caution and plan for brief downtime.

## Core Gateway Settings

```json5
{
  gateway: {
    port: 18789,              // Server port
    bind: "loopback",         // loopback | lan | all
    mode: "local",            // local | remote
    
    auth: {
      token: "secure-token",  // Or use env: ${OPENCLAW_GATEWAY_TOKEN}
      password: "password"    // Or use env: ${OPENCLAW_GATEWAY_PASSWORD}
    },
    
    reload: {
      mode: "hybrid",         // off | hot | restart | hybrid
      debounceMs: 300
    },
    
    remote: {
      enabled: false,
      url: "wss://gateway.example.com",
      token: "remote-token"
    }
  }
}
```

**Port Resolution Order:**
1. CLI `--port`
2. Env `OPENCLAW_GATEWAY_PORT`
3. Config `gateway.port`
4. Default `18789`

## Security & Auth

### Auth Token/Password

**REQUIRED** for non-loopback binds:

```json5
{
  gateway: {
    bind: "lan",  // or "all"
    auth: {
      token: "${OPENCLAW_GATEWAY_TOKEN}"  // Env var recommended
      // OR
      // password: "${OPENCLAW_GATEWAY_PASSWORD}"
    }
  }
}
```

⚠️ Never commit plaintext tokens to version control. Use env var substitution.

## TLS Configuration

```json5
{
  gateway: {
    tls: {
      enabled: true,
      cert: "/path/to/cert.pem",
      key: "/path/to/key.pem",
      ca: "/path/to/ca.pem"  // Optional: for client cert auth
    }
  }
}
```

## Tailscale Integration

```json5
{
  gateway: {
    tailscale: {
      enabled: true,
      authKey: "${TAILSCALE_AUTH_KEY}",
      hostname: "openclaw-gateway",
      // OR use existing tailnet:
      // controlUrl: "https://controlplane.tailscale.com"
    }
  }
}
```

## Hot Reload Modes

| Mode | Behavior |
|------|----------|
| `off` | No config reload |
| `hot` | Apply only hot-safe changes; warn on restart-required |
| `restart` | Restart on any config change |
| `hybrid` (default) | Hot-apply when safe, restart when required |

## What Requires Restart vs Hot-Reload

| Category | Fields | Restart? |
|----------|--------|----------|
| Gateway server | `gateway.*` (except `reload`, `remote`) | **YES** |
| Infrastructure | `discovery`, `canvasHost`, `plugins` | **YES** |
| Channels | `channels.*` | No |
| Agents & Models | `agents.*`, `models.*` | No |
| Tools | `tools.*` | No |
| Session | `session.*` | No |
| Hooks/Cron | `hooks.*`, `cron.*` | No |
| Messages | `messages.*` | No |

## Environment Variable Substitution

Reference env vars in any config string:

```json5
{
  gateway: {
    auth: {
      token: "${OPENCLAW_GATEWAY_TOKEN}"
    }
  },
  channels: {
    telegram: {
      botToken: "${TELEGRAM_BOT_TOKEN}"
    }
  }
}
```

**Rules:**
- Only uppercase names: `[A-Z_][A-Z0-9_]*`
- Missing vars throw error at load time
- Escape with `$${VAR}` for literal `$`

## Multiple Gateways on One Host

⚠️ Advanced use case. Requires unique values for each:

```bash
# Gateway A
OPENCLAW_CONFIG_PATH=~/.openclaw/a.json \
OPENCLAW_STATE_DIR=~/.openclaw-a \
  openclaw gateway --port 19001

# Gateway B
OPENCLAW_CONFIG_PATH=~/.openclaw/b.json \
OPENCLAW_STATE_DIR=~/.openclaw-b \
  openclaw gateway --port 19002
```

**Required unique values per instance:**
- `gateway.port`
- `OPENCLAW_CONFIG_PATH`
- `OPENCLAW_STATE_DIR`
- `agents.defaults.workspace` (recommended)

## Common Configurations

### Development (Local Only)
```json5
{
  gateway: {
    port: 18789,
    bind: "loopback"  // No auth required
  }
}
```

### LAN Access with Auth
```json5
{
  gateway: {
    port: 18789,
    bind: "lan",
    auth: {
      token: "${OPENCLAW_GATEWAY_TOKEN}"
    }
  }
}
```

### Public with Tailscale
```json5
{
  gateway: {
    port: 18789,
    bind: "loopback",  // Bind loopback, Tailscale handles external
    auth: {
      token: "${OPENCLAW_GATEWAY_TOKEN}"
    },
    tailscale: {
      enabled: true,
      authKey: "${TAILSCALE_AUTH_KEY}",
      hostname: "openclaw"
    }
  }
}
```

### Remote Gateway Mode
```json5
{
  gateway: {
    mode: "remote",
    remote: {
      enabled: true,
      url: "wss://gateway.example.com",
      token: "${REMOTE_GATEWAY_TOKEN}"
    }
  }
}
```

## Applying Gateway Changes

Since gateway changes require restart:

```bash
# 1. Get current config hash
openclaw gateway call config.get --params '{}'

# 2. Apply patch (gateway will restart automatically in hybrid mode)
openclaw gateway call config.patch --params '{
  "raw": "{ gateway: { port: 19000 } }",
  "baseHash": "<hash>",
  "sessionKey": "<session-key>"
}'

# 3. Wait for restart and verify
openclaw gateway status
```

## Troubleshooting

### "refusing to bind gateway ... without auth"
**Cause**: Non-loopback bind without token/password  
**Fix**: Add `gateway.auth.token` or bind to `loopback`

### "another gateway instance is already listening"
**Cause**: Port conflict  
**Fix**: Change `gateway.port` or stop other gateway

### "Gateway start blocked: set gateway.mode=local"
**Cause**: Config set to remote mode without remote config  
**Fix**: Set `gateway.mode: "local"` or configure `gateway.remote`

### "unauthorized" during connect
**Cause**: Auth mismatch between client and gateway  
**Fix**: Verify `OPENCLAW_GATEWAY_TOKEN` env var matches config
