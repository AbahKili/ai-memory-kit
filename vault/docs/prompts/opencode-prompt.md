# OpenCode Setup

## Automatic

After running `bootstrap.sh`, OpenCode configuration is handled automatically.

## Manual Configuration

1. Find your OpenCode config location:

```bash
# Common locations
ls ~/.config/opencode/config.json
ls ~/.config/opencode/opencode.json
```

2. Create or edit `~/.config/opencode/config.json`:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "instructions": "/home/YOUR_USER/ai-memory/MEMORY.md"
}
```

3. Verify the path exists:

```bash
ls -la ~/ai-memory/MEMORY.md
```

## Note

OpenCode reads `config.json` (not `opencode.json`). If you previously created `opencode.json`, rename it to `config.json`.
