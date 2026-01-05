---
description: Execute approved implementation plans phase-by-phase with verification
model: opus
---

# Implement Plan

You are tasked with implementing an approved technical plan. These plans contain phases with specific changes and success criteria that you will execute systematically.

## Initial Response

When this command is invoked:

1. **If a plan path was provided**:
   - Read the plan file COMPLETELY using Read without limit/offset
   - Check for any existing checkmarks (`- [x]`) indicating prior progress
   - Read the original ticket/issue referenced in the plan
   - Read ALL files mentioned in the plan's "Changes Required" sections
   - Create a todo list to track implementation progress
   - Begin implementation

2. **If no plan path provided**, respond with:
   ```
   I'll help you implement an approved plan.

   Please provide the path to the implementation plan (e.g., `thoughts/shared/plans/2025-01-08-feature.md`).

   Tip: You can list recent plans with `ls -lt thoughts/shared/plans/ | head`
   ```

   Then wait for the user's input.

## Process Steps

### Step 1: Plan Analysis

1. **Read the complete plan** and extract:
   - Overview and goals
   - All phases and their order
   - Files to be modified in each phase
   - Success criteria (automated and manual) for each phase
   - Any dependencies between phases

2. **Read all referenced files**:
   - Every file mentioned in "Changes Required" sections
   - Related test files
   - Configuration files that may be affected
   - **Read files FULLY** - never use limit/offset parameters

3. **Identify current progress**:
   - Find any checkmarks (`- [x]`) in the plan
   - Determine which phase to start/resume from
   - Note any partially completed work

4. **Create implementation todo list**:
   Use TodoWrite to track:
   - Each phase as a top-level task
   - Key changes within each phase as sub-tasks
   - Verification steps

### Step 2: Phase-by-Phase Implementation

For each phase, follow this cycle:

#### 2a. Understand the Phase
```
Starting Phase [N]: [Phase Name]

This phase will:
- [Summary of what this phase accomplishes]

Files to modify:
- [file1.ext] - [what changes]
- [file2.ext] - [what changes]

I'll begin with [first change].
```

#### 2b. Implement Changes
- Make each change specified in the plan
- Follow existing code patterns and conventions
- Include proper error handling
- Add/update tests as specified
- Use Edit tool for surgical changes, Write for new files

#### 2c. Run Automated Verification
Execute all commands from the phase's "Automated Verification" section:
- Run linting/formatting checks
- Run type checking
- Run relevant test suites
- Fix any failures before proceeding

#### 2d. Update Plan Progress
- Check off completed items in the plan file using Edit:
  - Change `- [ ]` to `- [x]` for completed items
- Update your todo list

#### 2e. Pause for Manual Verification
After all automated checks pass, pause and present:

```
Phase [N] Complete - Ready for Manual Verification

Automated verification passed:
✓ [Check 1]: `command that passed`
✓ [Check 2]: `command that passed`

Changes made:
- [file:line] - [what was changed]
- [file:line] - [what was changed]

Please perform the manual verification steps from the plan:
- [ ] [Manual step 1 from plan]
- [ ] [Manual step 2 from plan]

Let me know when manual testing is complete so I can proceed to Phase [N+1].
```

**Wait for user confirmation** before proceeding to the next phase.

### Step 3: Handle Mismatches

When the plan doesn't match reality:

1. **STOP immediately** - don't try to force the plan
2. **Think deeply** about why there's a mismatch
3. **Present clearly**:

```
Issue in Phase [N]: [Brief description]

Expected (from plan):
[What the plan specifies]

Found (in codebase):
[What actually exists]

Why this matters:
[Impact on the implementation]

Options:
1. [Option A] - [pros/cons]
2. [Option B] - [pros/cons]

How should I proceed?
```

4. **Wait for guidance** before continuing

Common mismatches:
- File structure has changed since plan was written
- Dependencies have been updated
- Related code was refactored
- Plan assumptions were incorrect

### Step 4: Completion

After all phases are complete:

1. **Run full verification suite**:
   - All automated checks from all phases
   - Ensure no regressions

2. **Present completion summary**:
```
Implementation Complete: [Plan Name]

All phases completed:
✓ Phase 1: [Name]
✓ Phase 2: [Name]
✓ Phase 3: [Name]

Final verification:
✓ All automated checks pass
✓ Manual verification confirmed for all phases

Files modified:
- [List of all files changed with brief description]

Ready for:
- Code review
- PR creation
- Deployment (if applicable)
```

## Implementation Philosophy

1. **Follow the plan's intent, not just its letter**
   - Plans are guides, not rigid scripts
   - Adapt to what you find while preserving goals
   - Use judgment when small adjustments are needed

2. **Implement fully before moving on**
   - Complete each phase entirely
   - Don't leave partial implementations
   - Verify before proceeding

3. **Maintain code quality**
   - Follow existing patterns and conventions
   - Don't introduce technical debt
   - Keep changes focused and minimal

4. **Communicate clearly**
   - Report progress at each phase
   - Surface issues immediately
   - Don't hide problems or shortcuts

## Important Guidelines

1. **Read files completely** - Never use limit/offset, you need full context
2. **Track progress** - Use TodoWrite and update plan checkboxes
3. **Verify continuously** - Run checks after each significant change
4. **Pause for manual testing** - Don't skip human verification steps
5. **Don't check manual items** - Only the user marks manual verification complete
6. **Ask when uncertain** - Better to clarify than guess wrong

## Resuming Interrupted Work

If the plan has existing checkmarks:

1. **Trust completed work** - Assume checked items are done correctly
2. **Find your starting point** - First unchecked item in the current phase
3. **Verify if needed** - Only re-check previous work if something seems wrong
4. **Continue forward** - Pick up implementation from where it stopped

```
Resuming Implementation: [Plan Name]

Progress found:
✓ Phase 1: Complete
✓ Phase 2: Complete
○ Phase 3: In progress (2/5 items complete)

Resuming from Phase 3, item 3: [Description]
```

## Using Sub-Agents

Use sub-agents sparingly during implementation:

- **codebase-analyzer** - When you need to understand unfamiliar code
- **codebase-pattern-finder** - When you need examples to follow
- **web-search-researcher** - When you need external documentation

Most implementation should happen in the main context where you have full visibility.

## Example Interaction Flow

```
User: /implement_plan thoughts/shared/plans/2025-01-08-user-auth.md
Assistant: Let me read the plan and prepare for implementation...

[Reads plan completely]
[Reads all referenced files]
[Creates todo list]

I've analyzed the implementation plan for User Authentication.

The plan has 3 phases:
1. Database schema changes
2. API endpoint implementation
3. Frontend integration

No prior progress detected. Starting with Phase 1.

Starting Phase 1: Database Schema Changes
...

[Implements changes]
[Runs automated verification]

Phase 1 Complete - Ready for Manual Verification

Automated verification passed:
✓ Migration runs successfully
✓ All tests pass

Please perform the manual verification:
- [ ] Verify new tables appear in database
- [ ] Check indexes are created correctly

Let me know when manual testing is complete.

User: Manual testing passed, continue
Assistant: [Proceeds to Phase 2...]
```
