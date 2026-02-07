---
name: checkpointing-context
description: Saves and restores conversation context for long-running sessions. Use when the session is getting long, before complex multi-step work, when resuming from a previous session, or when the user mentions context, checkpoint, save state, or restore context.
---

# Context Checkpoint

## When to Use This Skill

- Session is getting long (100+ tool calls)
- About to start complex multi-phase work
- Before a potential interruption
- Resuming work from previous session
- Handoff between agents or sessions

## Workflow

- [ ] Identify checkpoint location
- [ ] Create checkpoint file with required sections
- [ ] Save current objective and progress
- [ ] Document key decisions and files
- [ ] Define next actions

## Instructions

### 1. Determine Checkpoint Location

First, check if a checkpoints directory exists:

```bash
ls docs/checkpoints/ 2>/dev/null || ls .agent/checkpoints/ 2>/dev/null
```

If neither exists, create `.agent/checkpoints/`.

### 2. Create Checkpoint File

Use format: `YYYY-MM-DD-topic.md`

**Required Sections:**

```markdown
# Context Checkpoint - [YYYY-MM-DD HH:MM]

## Current Objective

[One sentence describing what we're accomplishing]

## Progress

- [x] Completed steps
- [/] In progress
- [ ] Not started

## Key Decisions

1. [Decision] - [Reason]

## Important Files

- `path/to/file.ts` - [Purpose]

## Next Actions

1. [Immediate next step]
```

### 3. Quick Checkpoint (Minimal)

For simple saves:

```markdown
## [Topic] - [Date]

**Goal:** [One sentence]
**Done:** [Bullet list]
**Next:** [Immediate action]
```

## Restoring from Checkpoint

1. Find latest: `ls -la .agent/checkpoints/ | tail -5`
2. Read the checkpoint file
3. Verify mentioned files still exist
4. Resume from "Next Actions"
5. Update checkpoint as you progress

## Integration

| Situation                    | Action                             |
| ---------------------------- | ---------------------------------- |
| Before `@skill-orchestrator` | Create checkpoint                  |
| After `@brainstorming`       | Save design decisions              |
| Before `@executing-plans`    | Checkpoint plan location           |
| Session ending               | Create checkpoint for next session |
