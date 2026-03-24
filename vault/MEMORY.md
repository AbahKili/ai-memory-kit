# MEMORY.md — AI Assistant Long-term Memory

> This file is the main entry point. Your AI reads this at the start of every session.
> Edit this file to give your AI persistent context about who you are and what you're working on.

---

## Quick Start

1. Edit this file (`MEMORY.md`) with your info
2. Edit files in the `memory/` folder for more details
3. Create project files in `projects/` folder
4. Configure your AI tool to point to this file

See `docs/prompts/` for tool-specific setup instructions.

---

## Identity

- **Name**: [Your Name]
- **Location**: [City, Country / Timezone]
- **Language**: [Primary language for communication]
- **Timezone**: [e.g., Asia/Jakarta (UTC+7)]

---

## Work Context

- **Role**: [Your job title/role]
- **Organization**: [Company or organization name]
- **Domain**: [What field/industry you work in]

---

## How I Work

- **Communication style**: [e.g., direct and concise / detailed explanations / mix]
- **Preferred language**: [English / Bahasa Indonesia / etc.]
- **Code style**: [Any specific conventions you follow]
- **Tools I use**:
  - OS: [e.g., Ubuntu Linux]
  - Editor/IDE: [e.g., VS Code, Neovim]
  - AI tools: [e.g., OpenCode, Claude Code]

---

## Active Projects

Detailed project notes go in the `projects/` folder.

### Project 1
- **Status**: [active/completed/on-hold]
- **Stack**: [tech stack]
- **Notes**: [brief description]

### Project 2
- **Status**: [active/completed/on-hold]
- **Stack**: [tech stack]
- **Notes**: [brief description]

---

## Important Links

- [Link Name]: [URL]
- [Link Name]: [URL]

---

## Team / Contacts

- [Name]: [Role] — [context]

---

## Technical Stack

```
OS:          [e.g., Ubuntu 24.04]
Shell:       [e.g., zsh]
Language:    [e.g., Node.js, Python]
AI Runtime:  [e.g., Ollama, Claude API]
Git Hosting: [e.g., GitHub, GitLab]
```

---

## Notes

> Any ad-hoc notes that don't fit elsewhere go here or in `memory/context.md`

---

## For AI Assistants

When you finish a session with significant decisions, context changes, or progress on projects:

1. Update relevant files in `memory/` and `projects/`
2. Update the date at the top of files you modified
3. If git is initialized, commit and push changes

Check `memory/decisions.md` for architectural decisions that don't need re-discussing.
