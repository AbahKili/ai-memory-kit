# AI Memory Kit

> A universal, tool-agnostic AI memory system using Obsidian vault.
> Works with OpenCode, Claude Code, and any AI coding assistant that supports external memory files.

## What is this?

Give your AI coding assistant **persistent memory** across sessions. Instead of re-explaining context every time you open a new chat, your AI reads your vault and knows who you are, what you're working on, and how you prefer to work.

## How it works

```
┌─────────────────┐      ┌──────────────────┐      ┌─────────────────┐
│  You (any IDE)  │ ───▶ │   AI Assistant   │ ───▶ │  Obsidian Vault │
└─────────────────┘      │  (OpenCode/Claude│      │  (Long-term     │
                         │   Code/etc.)     │      │   Memory)       │
                         └──────────────────┘      └─────────────────┘
                                    │
                         AI reads MEMORY.md
                         at the start of every
                         session
```

## Features

- **Universal** — Works with any AI tool that reads external files
- **Cross-platform** — Linux, macOS, Windows (WSL)
- **Non-destructive** — Won't overwrite your existing files
- **Template included** — Ready to customize out of the box
- **Git-syncable** — Keep your memory in version control, sync across devices

## Quick Start

### Automatic Installation

```bash
# Clone the repo
git clone https://github.com/AbahKili/ai-memory-kit.git
cd ai-memory-kit/setup

# Run the installer (auto-detects your OS)
./bootstrap.sh
```

The installer will:
1. Detect your operating system
2. Ask where you want to store your vault (default: `~/ai-memory/`)
3. Create the vault structure
4. Configure your AI tool to read `MEMORY.md`

### Manual Installation

1. Copy `vault/` to your preferred location
2. Edit `vault/MEMORY.md` with your info
3. Configure your AI tool (see [AI Tool Configuration](#ai-tool-configuration))

## AI Tool Configuration

### OpenCode

Create `~/.config/opencode/config.json`:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "instructions": "/path/to/your/vault/MEMORY.md"
}
```

### Claude Code

Create `~/.claude/projects/default/.claude/memory.md` or set `CLAUDE_MEMORY_PATH` env var.

### Other Tools

Any AI tool that supports reading external files can be configured to point to `MEMORY.md`.

## Vault Structure

```
vault/
├── MEMORY.md              # ⭐ Main memory file — AI reads this
├── memory/
│   ├── user-profile.md    # Who you are
│   ├── decisions.md       # Architectural/technical decisions
│   └── context.md         # Current situational context
├── projects/
│   └── .gitkeep           # Project-specific notes
└── docs/
    └── prompts/           # Tool-specific setup prompts
```

## File Reference

| File | Purpose |
|------|---------|
| `MEMORY.md` | Main entry point — AI reads this at session start |
| `memory/user-profile.md` | Personal info, preferences, how you work |
| `memory/decisions.md` | Final technical decisions (stop re-discussing) |
| `memory/context.md` | Ad-hoc situational notes (deadlines, URLs, etc.) |
| `projects/` | Per-project status and notes |

## Recommended Workflow

1. **Session start** — AI reads `MEMORY.md` automatically
2. **During session** — AI updates relevant memory files
3. **Session end** — AI commits and pushes changes (if configured)

## License

MIT License — use freely, just include credit.

## Contributing

Contributions welcome! Open an issue or PR.
