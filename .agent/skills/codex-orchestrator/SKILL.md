---
name: orchestrating-codex-agents
description: Spawns OpenAI Codex agents in parallel for coding tasks. Use when needing parallel execution, background research, long-running operations, or when the user mentions codex, parallel agents, spawn agent, or background coding task.
---

# Codex Orchestrator

## Purpose

Delegate coding work to Codex agents running in parallel tmux sessions while Claude/Gemini handles strategic thinking and synthesis.

## When to Use

- Parallel investigation of different codebase parts
- Long-running background tasks
- Research that shouldn't block main conversation
- Implementation tasks while you continue planning
- Multiple agents for different subtasks

---

## Prerequisites

| Dependency     | Purpose               | Install                                     |
| -------------- | --------------------- | ------------------------------------------- |
| tmux           | Terminal multiplexer  | `brew install tmux`                         |
| Bun            | JavaScript runtime    | `curl -fsSL https://bun.sh/install \| bash` |
| Codex CLI      | OpenAI's coding agent | `npm install -g @openai/codex`              |
| OpenAI account | API access            | `codex --login`                             |

---

## Quick Start

```bash
# Start an agent
codex-agent start "Review this codebase for security vulnerabilities" --map

# Check status
codex-agent jobs --json

# See output
codex-agent capture <jobId>

# Redirect mid-task
codex-agent send <jobId> "Focus on the authentication module instead"
```

---

## Commands

| Command            | Description                 |
| ------------------ | --------------------------- |
| `start <prompt>`   | Start agent with prompt     |
| `status <id>`      | Check job status            |
| `send <id> <msg>`  | Redirect running agent      |
| `capture <id> [n]` | Get last n lines output     |
| `output <id>`      | Get full session output     |
| `jobs --json`      | List all jobs with metadata |
| `kill <id>`        | Terminate job (last resort) |

---

## Options

| Option               | Description                        |
| -------------------- | ---------------------------------- |
| `--map`              | Include codebase map (recommended) |
| `-r high`            | High reasoning effort              |
| `-s read-only`       | Research only, no file changes     |
| `-s workspace-write` | Allow file modifications           |
| `-f <glob>`          | Include specific files             |

---

## Workflow Integration

### Claude/Gemini as Orchestrator

1. **Plan** → Break request into agent-sized tasks
2. **Spawn** → `codex-agent start` for each task
3. **Monitor** → `codex-agent jobs --json`
4. **Redirect** → `codex-agent send` if drifting
5. **Synthesize** → Combine agent findings

### Pipeline Stages

```
Ideation → Research → Synthesis → PRD → Implementation → Review → Testing
```

Each stage uses appropriate agent configuration:

- **Research**: `-s read-only --map`
- **Implementation**: `-s workspace-write --map -r high`

---

## Tips

- Use `send` to redirect - don't kill and respawn
- Use `--map` with codebase map for context
- Use `-s read-only` for research tasks
- Use `-r xhigh` for complex reasoning
- Check `jobs --json` for structured data
