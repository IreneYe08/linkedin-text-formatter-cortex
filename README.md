# LinkedIn Text Formatter — Cortex Workspace

**Agent Skill for Cortex players.** Draft in Cortex → paste-ready LinkedIn post. No browser tab. No API keys.

![Python 3.8+](https://img.shields.io/badge/python-3.8+-blue.svg)
![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)

This repo is the **Cortex-only edition** — self-contained scripts plus PM/GTM writing guidelines.

For Cursor, Claude Code, and Codex adapters, see the [multi-platform repo](https://github.com/IreneYe08/linkedin-smart-formatter).

## Install

### Option A — clone into skills folder (recommended)

**Windows**

```powershell
git clone https://github.com/IreneYe08/linkedin-text-formatter-cortex.git $env:USERPROFILE\.cortex\skills\linkedin-text-formatter
py -3 $env:USERPROFILE\.cortex\skills\linkedin-text-formatter\scripts\linkedin_post.py --self-test
```

**macOS / Linux**

```bash
git clone https://github.com/IreneYe08/linkedin-text-formatter-cortex.git ~/.cortex/skills/linkedin-text-formatter
python ~/.cortex/skills/linkedin-text-formatter/scripts/linkedin_post.py --self-test
```

### Option B — install script

Clone anywhere, then run:

```powershell
git clone https://github.com/IreneYe08/linkedin-text-formatter-cortex.git
cd linkedin-text-formatter-cortex
.\install.ps1   # Windows
# ./install.sh  # macOS / Linux
```

Restart Cortex Agent (or open a new session) so the skill loads.

## What's included

| File | Purpose |
|------|---------|
| `SKILL.md` | Agent instructions |
| `linkedin-post-guideline.md` | 8-block high-performing post structure |
| `Anti-AI_Writing_Guidelines.md` | Human voice, anti-AI patterns |
| `layout-rules.md` | Smart layout heuristics |
| `scripts/` | Python formatter (stdlib only) |

## Usage in Cortex

Ask the agent:

> Format this LinkedIn post / Write a LinkedIn post about [topic] and format it for paste

The agent runs `scripts/linkedin_post.py` and returns copy-paste output.

## Update

```powershell
cd $env:USERPROFILE\.cortex\skills\linkedin-text-formatter
git pull
```

If you used `install.ps1` from a separate clone, pull there and re-run the install script.

## CLI (manual)

```bash
python scripts/linkedin_post.py --file draft.txt --count --explain
```

Flags: `--less-bold`, `--no-hashtags`, `--hashtags N`, `--no-promote-hook`, `--self-test`

## Related

- [linkedin-smart-formatter](https://github.com/IreneYe08/linkedin-smart-formatter) — Cursor, Claude Code, Codex, shared engine
