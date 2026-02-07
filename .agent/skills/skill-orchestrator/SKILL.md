---
name: orchestrating-skills
description: Meta-orchestration skill that chains multiple skills in sequence for complex workflows. Use when a task requires coordinating multiple skills, multi-phase work, or when user asks to "use multiple skills", "chain skills", or needs comprehensive workflows.
---

# Skill Orchestrator

## Purpose

Coordinate multiple skills in logical sequence to complete complex, multi-phase tasks efficiently.

## When to Use

- Task requires **multiple domains** (e.g., design → implement → test → deploy)
- User requests comprehensive workflow
- Work naturally breaks into distinct phases
- Previous skill recommends handoff to another skill

---

## Orchestration Patterns

### Pattern 1: Feature Development Pipeline

```
1. @brainstorming          → Clarify requirements, design approach
2. @writing-plans          → Create detailed TDD implementation plan
3. @executing-plans        → Implement task by task
4. @lint-and-validate      → Check code quality
5. @test-driven-development → Verify tests pass
6. @verification-before-completion → Final checks
7. @create-pr              → Open pull request
```

### Pattern 2: Bug Fix Pipeline

```
1. @systematic-debugging   → Understand the root cause
2. @find-bugs              → Identify related issues
3. @debugger               → Fix the issues
4. @test-fixing            → Make tests pass
5. @verification-before-completion → Confirm fix works
```

### Pattern 3: AI Feature Pipeline

```
1. @brainstorming          → Design AI feature
2. @ai-engineer            → Architecture decisions
3. @rag-engineer           → If RAG needed
4. @prompt-engineer        → Design prompts
5. @langchain-architecture → Implementation patterns
6. @llm-evaluation         → Evaluation strategy
```

### Pattern 4: Code Review Pipeline

```
1. @find-bugs              → Identify issues in changes
2. @code-reviewer          → Comprehensive review
3. @security-auditor       → Security check
4. @performance-engineer   → Performance analysis
```

---

## How to Orchestrate

### Step 1: Analyze Task Complexity

Determine if task needs orchestration:

| Single Skill    | Multi-Skill Orchestration  |
| --------------- | -------------------------- |
| Fix typo        | Build new feature          |
| Answer question | Refactor + test + deploy   |
| Quick edit      | Security audit + hardening |

### Step 2: Select Pipeline or Custom Sequence

- Use predefined pipeline if it matches
- Build custom sequence for unique workflows

### Step 3: Execute Sequentially

**For each skill in sequence:**

1. Announce: "Using @skill-name for [purpose]"
2. Execute the skill fully
3. Capture outputs/artifacts
4. Pass context to next skill
5. Proceed only after skill completion

### Step 4: Track Progress

Maintain checklist:

```markdown
## Orchestration Progress

- [x] Phase 1: brainstorming - Design validated
- [x] Phase 2: writing-plans - Plan created
- [/] Phase 3: executing-plans - In progress (3/7 tasks)
- [ ] Phase 4: verification
```

---

## Context Handoff Between Skills

When transitioning between skills, pass:

- **Artifacts**: Files, docs, code created
- **Decisions**: Key choices made
- **Constraints**: Limitations discovered
- **Next actions**: What the next skill should focus on

---

## Exit Criteria

Orchestration is complete when:

- All phases are marked done
- Final verification passes
- User objective is achieved
- No handoff to another skill is needed
