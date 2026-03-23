---
name: gstack
description: |
  Garry Tan's Claude Code skill pack - turns AI into a virtual engineering team.
  Use when user mentions gstack, or wants structured development workflows.

  Short commands:
  - /gs-hours - YC Office Hours (brainstorming)
  - /gs-plan - Plan review (CEO/eng/design)
  - /gs-review - Code review
  - /gs-qa - QA testing
  - /gs-ship - Create PR & deploy
  - /gs-debug - Debug & investigate
  - /gs-retro - Weekly retrospective
  - /gs-design - Design consultation/review
  - /gs-docs - Document release
  - /gs-2nd - Second opinion (codex)
  - /gs-safe - Production safety (careful/guard/freeze)

  Proactively suggest when:
  - User brainstorming → /gs-hours
  - User wants review → /gs-review
  - User debugging → /gs-debug
  - User shipping → /gs-ship
  - User testing → /gs-qa
---

# gstack for OpenClaw

This skill integrates Garry Tan's gstack workflow with OpenClaw, allowing you to
use structured development workflows from any channel (Feishu, Telegram, WhatsApp, etc.)

## Prerequisites

1. gstack must be installed for Claude Code:
   ```bash
   git clone https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
   cd ~/.claude/skills/gstack && ./setup
   ```

2. For browse/QA features, bun is required:
   ```bash
   curl -fsSL https://bun.sh/install | bash
   ```

## Usage

When the user triggers a gstack command, you will:

1. **Parse the command** - Extract which gstack skill to use
2. **Set up context** - Ensure we're in a git repository
3. **Invoke the skill** - Read and execute the appropriate SKILL.md from ~/.claude/skills/gstack/
4. **Adapt for chat** - Since we can't use AskUserQuestion interactively in chat,
   present options as numbered choices and wait for user response

## Skill Mapping

| Short Command | gstack Skill | Description |
|--------------|--------------|-------------|
| /gs-hours | office-hours/SKILL.md | YC Office Hours |
| /gs-plan-ceo | plan-ceo-review/SKILL.md | CEO review |
| /gs-plan-eng | plan-eng-review/SKILL.md | Eng review |
| /gs-plan-design | plan-design-review/SKILL.md | Design review |
| /gs-review | review/SKILL.md | Code review |
| /gs-qa | qa/SKILL.md | QA testing |
| /gs-ship | ship/SKILL.md | Ship/PR |
| /gs-debug | investigate/SKILL.md | Debug |
| /gs-retro | retro/SKILL.md | Retrospective |
| /gs-design | design-consultation/SKILL.md | Design help |
| /gs-design-audit | design-review/SKILL.md | Visual audit |
| /gs-docs | document-release/SKILL.md | Doc updates |
| /gs-2nd | codex/SKILL.md | Second opinion |
| /gs-safe | careful/SKILL.md | Production safety |
| /gs-freeze | freeze/SKILL.md | Scope freeze |
| /gs-guard | guard/SKILL.md | Max safety |
| /gs-unfreeze | unfreeze/SKILL.md | Unfreeze |
| /gs-browse | browse/SKILL.md | Browser |

## Execution Flow

When user says "/gstack-office-hours I have an idea for a SaaS":

1. Read the skill file:
   ```bash
   cat ~/.claude/skills/gstack/office-hours/SKILL.md
   ```

2. Follow the skill's workflow, adapting for chat:
   - Instead of AskUserQuestion, present numbered options
   - Wait for user to reply with choice
   - Continue through the workflow

3. For skills that need code access:
   - Use the `read` tool to examine files
   - Use the `exec` tool to run git commands, tests, etc.

4. For browse/QA skills:
   - Use the browser tool if available
   - Or guide user to run locally with Claude Code

## Chat Adaptations

Since chat channels don't support interactive AskUserQuestion:

**Original (Claude Code):**
> Use AskUserQuestion with options A, B, C

**Adapted (OpenClaw Chat):**
> Please choose:
> 1) Option A description
> 2) Option B description
> 3) Option C description
>
> Reply with the number of your choice.

Then wait for user response before continuing.

## Example Session

**User:** /gstack-office-hours I want to build a task management app

**Assistant:**
1. Reads office-hours/SKILL.md
2. Starts Phase 1: Context Gathering
3. Asks: "Before we dig in — what's your goal with this?"
   - 1) Building a startup
   - 2) Hackathon / demo
   - 3) Open source / learning
   - 4) Having fun / side project

**User:** 1

**Assistant:**
4. Enters Startup Mode (Phase 2A)
5. Asks Q1: Demand Reality
6. Continues through workflow...

## Notes

- Design docs are saved to ~/.gstack/projects/ (same as Claude Code)
- For browse-dependent skills, user may need to run locally
- Some skills work better with full Claude Code access
- Telemetry respects gstack's existing configuration
