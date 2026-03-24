# Claude Code Setup

## Method 1: Project Memory (Recommended)

Create a `.claude` directory in your project vault:

```bash
mkdir -p ~/ai-memory/.claude/commands
```

Claude Code will automatically look for `.claude/memory.md` in the current project directory.

## Method 2: Global Memory

Set the `CLAUDE_MEMORY_PATH` environment variable:

```bash
# Add to your shell config (~/.zshrc or ~/.bashrc)
export CLAUDE_MEMORY_PATH="$HOME/ai-memory/MEMORY.md"
```

## Method 3: Symlink to Default Project

```bash
# Create default project directory
mkdir -p ~/.claude/projects/default/.claude

# Symlink your memory file
ln -sf ~/ai-memory/MEMORY.md ~/.claude/projects/default/.claude/memory.md
```

## Verification

```bash
# Check if memory is loaded
claude --print "What is my name?" 2>/dev/null || echo "Run claude in your vault directory"
```

## Notes

- Claude Code needs to be run from within your vault directory (or a subdirectory) to load project memory
- Global memory via `CLAUDE_MEMORY_PATH` works from any directory
