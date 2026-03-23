# gstack-skill for OpenClaw

[![OpenClaw Skill](https://img.shields.io/badge/OpenClaw-Skill-blue)](https://openclaw.ai)
[![gstack](https://img.shields.io/badge/gstack-v1.1.0-green)](https://github.com/garrytan/gstack)

Garry Tan's gstack workflow integrated for OpenClaw. Use structured development workflows from any channel (Feishu, Telegram, WhatsApp, Discord, etc.)

## Features

- **18 gstack skills** available via short commands
- **Multi-channel** - Works in Feishu, Telegram, WhatsApp, Discord, etc.
- **Same workflows** - Uses original gstack SKILL.md files

## Installation

### Prerequisites

1. Install gstack for Claude Code:
```bash
git clone https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
cd ~/.claude/skills/gstack && ./setup
```

2. Install bun (for browse/QA features):
```bash
curl -fsSL https://bun.sh/install | bash
```

### Install this skill

```bash
# Clone to OpenClaw skills directory
git clone https://github.com/YOUR_USERNAME/gstack-skill.git \
  ~/.nvm/versions/node/v24.13.0/lib/node_modules/openclaw/skills/gstack
```

## Commands

| Command | Description |
|---------|-------------|
| `/gs-hours` | YC Office Hours (brainstorming) |
| `/gs-plan-ceo` | CEO/strategic review |
| `/gs-plan-eng` | Engineering/architecture review |
| `/gs-plan-design` | Design/UX review |
| `/gs-review` | Code review before merge |
| `/gs-qa` | QA testing with browser |
| `/gs-ship` | Create PR and deploy |
| `/gs-debug` | Debug & root cause analysis |
| `/gs-retro` | Weekly retrospective |
| `/gs-design` | Design consultation |
| `/gs-design-audit` | Visual design audit |
| `/gs-docs` | Post-ship documentation |
| `/gs-2nd` | Second opinion (codex) |
| `/gs-safe` | Production safety mode |
| `/gs-freeze` | Scope edits to one module |
| `/gs-guard` | Maximum safety mode |
| `/gs-unfreeze` | Remove edit restrictions |
| `/gs-browse` | Browser automation |

## Usage

Just type the command in any OpenClaw channel:

```
/gs-hours I have a startup idea
```

The assistant will:
1. Read the corresponding gstack SKILL.md
2. Execute the workflow
3. Present options as numbered choices (adapted for chat)
4. Generate design docs to `~/.gstack/projects/`

## Example

**You:** `/gs-hours I want to build a task management app`

**Assistant:**
> Before we dig in — what's your goal with this?
> 1) Building a startup
> 2) Hackathon / demo
> 3) Open source / learning
> 4) Having fun / side project

**You:** `1`

**Assistant:** (continues with YC Office Hours workflow...)

## How It Works

1. **Trigger detection** - OpenClaw recognizes `/gs-*` commands
2. **Skill loading** - Reads corresponding SKILL.md from `~/.claude/skills/gstack/`
3. **Chat adaptation** - Converts AskUserQuestion to numbered choices
4. **Workflow execution** - Follows gstack's structured process

## Files

```
gstack-skill/
├── SKILL.md           # Main skill definition
├── gstack-helper.sh   # Helper script
└── README.md          # This file
```

## Credits

- [gstack](https://github.com/garrytan/gstack) by Garry Tan (YC)
- [OpenClaw](https://github.com/openclaw/openclaw) - AI Gateway

## License

MIT
