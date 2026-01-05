# Research-Plan-Implement Workflow

A structured workflow for creating, iterating, validating implementation plans and managing session handoffs with Claude Code agents.

## Overview

This workflow provides a systematic approach to software development:

1. **Research** - Gather context using specialized agents
2. **Plan** - Create detailed implementation plans interactively
3. **Implement** - Execute plans with clear success criteria
4. **Handoff** - Transfer context between sessions seamlessly

## Directory Structure

```
research-plan-implement-workflow/
├── commands/           # Claude Code slash commands
│   ├── create_plan.md     # Create new implementation plans
│   ├── iterate_plan.md    # Update existing plans
│   ├── implement_plan.md  # Execute approved plans phase-by-phase
│   ├── validate_plan.md   # Verify implementation matches plan
│   ├── create_handoff.md  # Create session handoff document
│   └── resume_handoff.md  # Resume from handoff document
├── agents/             # Specialized research agents
│   ├── codebase-locator.md       # Find files by topic/feature
│   ├── codebase-analyzer.md      # Analyze implementation details
│   ├── codebase-pattern-finder.md # Find similar code patterns
│   ├── thoughts-locator.md       # Find thought documents
│   ├── thoughts-analyzer.md      # Extract insights from docs
│   ├── web-search-researcher.md  # Research external sources
│   └── github-repo-manager.md    # GitHub operations
├── scripts/
│   └── spec_metadata.sh   # Generate document metadata
└── README.md
```

## Installation

Copy the contents to your project's `.claude/` directory:

```bash
# Copy commands
cp commands/*.md /path/to/project/.claude/commands/

# Copy agents
cp agents/*.md /path/to/project/.claude/agents/

# Copy scripts
mkdir -p /path/to/project/scripts
cp scripts/spec_metadata.sh /path/to/project/scripts/
```

## Commands

### `/create_plan`

Creates detailed implementation plans through interactive research and iteration.

```bash
/create_plan                              # Start interactive planning
/create_plan thoughts/shared/tickets/issue_123.md  # Plan from ticket
/create_plan think deeply about feature X  # Deep analysis mode
```

**Features:**
- Spawns parallel research agents for context gathering
- Interactive refinement with user feedback
- Generates structured plans with success criteria
- Separates automated vs manual verification

### `/iterate_plan`

Updates existing plans based on feedback with surgical precision.

```bash
/iterate_plan thoughts/shared/plans/2025-01-08-feature.md
/iterate_plan path/to/plan.md - add error handling phase
```

### `/implement_plan`

Executes approved implementation plans phase-by-phase with verification.

```bash
/implement_plan thoughts/shared/plans/2025-01-08-feature.md
```

**Features:**
- Reads plan and all referenced files completely
- Implements each phase systematically
- Runs automated verification after each phase
- Pauses for manual verification before proceeding
- Tracks progress with checkboxes in the plan file
- Handles mismatches between plan and reality gracefully

### `/validate_plan`

Validates that implementation matches the plan specifications.

```bash
/validate_plan thoughts/shared/plans/2025-01-08-feature.md
```

**Outputs:**
- Implementation status for each phase
- Automated verification results
- Code review findings
- Manual testing checklist

### `/create_handoff`

Creates a handoff document to transfer context to a new session.

```bash
/create_handoff
```

**Captures:**
- Current task status
- Recent changes (file:line references)
- Key learnings and discoveries
- Artifacts produced
- Next steps

### `/resume_handoff`

Resumes work from a handoff document with context validation.

```bash
/resume_handoff thoughts/shared/handoffs/ENG-1234/2025-01-08_13-55-22_description.md
/resume_handoff ENG-1234  # Find most recent handoff for ticket
```

## Agents

### Codebase Research Agents

| Agent | Color | Purpose | Tools |
|-------|-------|---------|-------|
| `codebase-locator` | 🔵 cyan | Find files by topic/feature | Grep, Glob, LS |
| `codebase-analyzer` | 🟢 green | Analyze implementation details | Read, Grep, Glob, LS |
| `codebase-pattern-finder` | 🟣 magenta | Find similar implementations | Grep, Glob, Read, LS |

### Documentation Agents

| Agent | Color | Purpose | Tools |
|-------|-------|---------|-------|
| `thoughts-locator` | ⚪ white | Find thought documents | Grep, Glob, LS |
| `thoughts-analyzer` | 🔘 gray | Extract actionable insights | Read, Grep, Glob, LS |

### External Research

| Agent | Color | Purpose | Tools |
|-------|-------|---------|-------|
| `web-search-researcher` | 🟡 yellow | Research external sources | WebSearch, WebFetch, Read |
| `github-repo-manager` | 🔷 blue | GitHub operations | GitHub MCP tools |

## Directory Conventions

### Plans
```
thoughts/shared/plans/YYYY-MM-DD-ENG-XXXX-description.md
thoughts/shared/plans/YYYY-MM-DD-description.md  # No ticket
```

### Handoffs
```
thoughts/shared/handoffs/ENG-XXXX/YYYY-MM-DD_HH-MM-SS_description.md
thoughts/shared/handoffs/general/YYYY-MM-DD_HH-MM-SS_description.md
```

### Research
```
thoughts/shared/research/YYYY-MM-DD-topic.md
```

## Plan Template Structure

```markdown
# [Feature] Implementation Plan

## Overview
## Current State Analysis
## Desired End State
## What We're NOT Doing
## Implementation Approach

## Phase 1: [Name]
### Overview
### Changes Required
### Success Criteria
#### Automated Verification
#### Manual Verification

## Phase 2: [Name]
...

## Testing Strategy
## Performance Considerations
## Migration Notes
## References
```

## Configuration

This workflow uses conventions that you may want to customize for your project:

### Directory Structure
The default `thoughts/` directory structure can be changed. Update these paths in the command files:
- `thoughts/shared/plans/` - Implementation plans
- `thoughts/shared/research/` - Research documents
- `thoughts/shared/handoffs/` - Session handoffs
- `thoughts/shared/tickets/` - Ticket documentation

### Ticket Naming
The default uses `ENG-XXXX` format (e.g., `ENG-1234`). Update examples in command files to match your ticket system (e.g., `JIRA-123`, `#456`, `PROJ-789`).

### Build Commands
Update the example commands in `create_plan.md` and `iterate_plan.md` to match your project:
- Replace `pnpm lint` with your linter command
- Replace `uv run pytest` with your test command
- Replace `pnpm type-check` with your type checker

### Script Path
Update the path in `create_handoff.md` if you place `spec_metadata.sh` elsewhere.

## Best Practices

1. **Always read files completely** before planning
2. **Spawn research tasks in parallel** for efficiency
3. **Get user confirmation** before major decisions
4. **Include file:line references** in all plans
5. **Separate automated vs manual** verification
6. **No open questions** in final plans
7. **Create handoffs** before ending sessions

## License

MIT
