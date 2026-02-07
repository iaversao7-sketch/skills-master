---
name: creating-agent-skills
description: Generates high-quality skill directories for the Antigravity agent environment. Use when the user asks to create a new skill, build agent capabilities, or mentions skill creation, skill generation, or agent tooling.
---

# Antigravity Skill Creator

## When to Use This Skill

- User requests creation of a new skill for the Antigravity agent
- User wants to build agent capabilities or extend functionality
- User mentions "create a skill", "build a skill", or "skill generator"
- User needs to scaffold a `.agent/skills/` directory structure

## Core Structural Requirements

Every skill you generate must follow this folder hierarchy:

```
<skill-name>/
├── SKILL.md          # Required: Main logic and instructions
├── scripts/          # Optional: Helper scripts
├── examples/         # Optional: Reference implementations
└── resources/        # Optional: Templates or assets
```

## YAML Frontmatter Standards

The `SKILL.md` must start with YAML frontmatter following these strict rules:

| Field           | Rules                                                                                                                                                 |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| **name**        | Gerund form (e.g., `testing-code`, `managing-databases`). Max 64 chars. Lowercase, numbers, and hyphens only. No "claude" or "anthropic" in the name. |
| **description** | Written in **third person**. Must include specific triggers/keywords. Max 1024 chars.                                                                 |

**Example:**

```yaml
---
name: testing-react-components
description: Automates React component testing with Vitest. Use when the user mentions component testing, Vitest setup, or React test automation.
---
```

## Writing Principles

### Conciseness

- Assume the agent is smart
- Do not explain obvious concepts (what a PDF is, what a Git repo is)
- Focus only on the unique logic of the skill

### Progressive Disclosure

- Keep `SKILL.md` under 500 lines
- Link to secondary files if more detail is needed: `[See ADVANCED.md](ADVANCED.md)`
- Only one level deep for linked documentation

### Path Formatting

- Always use forward slashes `/` for paths, never `\`

### Degrees of Freedom

| Freedom Level | Format                 | Use Case                        |
| ------------- | ---------------------- | ------------------------------- |
| **High**      | Bullet Points          | Heuristics, flexible guidance   |
| **Medium**    | Code Blocks            | Templates, patterns             |
| **Low**       | Specific Bash Commands | Fragile operations, exact steps |

## Workflow & Feedback Loops

For complex tasks, include:

### 1. Checklists

Provide markdown checklists the agent can copy and update:

```markdown
## Progress Tracker

- [ ] Step 1: Initialize configuration
- [ ] Step 2: Validate dependencies
- [ ] Step 3: Execute main logic
- [ ] Step 4: Verify results
```

### 2. Validation Loops

Use a "Plan-Validate-Execute" pattern:

```markdown
## Validation Pattern

1. **Plan**: Determine required changes
2. **Validate**: Run `script.sh --dry-run` to preview
3. **Execute**: Apply changes only after validation passes
```

### 3. Error Handling

- Treat scripts as "black boxes"
- Instruct the agent to run `--help` if unsure about usage

## Output Template

When creating a skill, output in this format:

---

### Folder Structure

**Path:** `.agent/skills/[skill-name]/`

### SKILL.md

```markdown
---
name: [gerund-name]
description: [3rd-person description with triggers]
---

# [Skill Title]

## When to Use This Skill

- [Trigger 1]
- [Trigger 2]

## Workflow

[Insert checklist or step-by-step guide]

## Instructions

[Specific logic, code snippets, or rules]

## Resources

- [Link to scripts/ or resources/ if applicable]
```

### Supporting Files

(If applicable, provide content for `scripts/`, `examples/`, or `resources/`)

---

## Example: Creating a Deployment Guard Skill

**User Request:** "Create a skill for pre-deployment validation"

**Generated Output:**

### Folder Structure

**Path:** `.agent/skills/guarding-deployments/`

### SKILL.md

````markdown
---
name: guarding-deployments
description: Validates code before deployment by running tests, linting, and security checks. Use when the user mentions deploy, release, or pre-deployment validation.
---

# Deployment Guard

## When to Use This Skill

- User is about to deploy code to production
- User mentions "release", "deploy", or "ship to prod"
- User wants pre-deployment checks

## Workflow

- [ ] Run unit tests
- [ ] Execute linter
- [ ] Perform security scan
- [ ] Validate environment variables
- [ ] Check for pending migrations

## Instructions

### 1. Run All Checks

```bash
npm run test && npm run lint && npm run security:check
```
````

### 2. Validate Environment

Ensure all required env vars are set before proceeding:

```bash
./scripts/validate-env.sh
```

### 3. Final Approval

Only proceed if all checks pass. If any fail, report the specific failure to the user.

```

---

## Quick Reference

| Element | Guideline |
|---------|-----------|
| Skill name | Gerund form, lowercase, hyphens only |
| Description | Third person, include triggers |
| Paths | Always use `/` |
| SKILL.md length | Under 500 lines |
| Complex tasks | Include checklists and validation loops |
| Scripts | Treat as black boxes, use `--help` |
```
