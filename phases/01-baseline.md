# Phase 1: Baseline

## Goal
Establish the "north star" — the original intent, scope, success criteria, and constraints against which current state will be compared.

## Entry condition
Phase 0 is complete. Mode and north star source are established.

## Actions

### If DO artifact exists (both modes)

1. **Parse the artifact for structured fields.** Extract:
   - Problem statement (first clear statement of what the project aims to solve)
   - Jobs To Be Done (the "when/want/so" structure)
   - Requirements (classified must-have vs nice-to-have)
   - Success criteria (testable conditions)
   - HMW question (the primary "How Might We" framing)
   - Scope boundaries (what is explicitly IN and OUT)
   - Constraints (technical, organizational, temporal)
   - Quality score from original discovery

2. **Validate with user.** Present a summary: "Your original intent was [problem statement], serving [JTBD], with success measured by [criteria]. Does this still represent what you set out to do?"

3. **Quick mode compact**: Extract only problem statement, top 3 needs, primary JTBD, and key constraint. Skip detailed requirements and secondary constraints.

### If no DO artifact (manual intent)

**Full mode** — conduct focused interview:
1. "What was the problem you set out to solve?"
2. "What did success look like when you started?"
3. "What constraints were non-negotiable?"
4. "What scope was explicitly in or out?"

**Quick mode compact** — three questions only:
1. "What was the original goal?"
2. "What did success look like?"
3. "What was the one constraint that mattered most?"

### Build the Baseline Profile

Structure the extracted information into:

```markdown
## Baseline Profile

### Problem Statement
[One clear sentence]

### Primary JTBD
When [situation], I want to [motivation], so I can [outcome].

### Success Criteria
| # | Criterion | How to Verify |
|---|-----------|---------------|
| 1 | [criterion] | [method] |

### Scope Boundaries
- **In scope**: [list]
- **Out of scope**: [list]

### Key Constraints
- [constraint 1]
- [constraint 2]

### HMW Question
[Primary framing question]
```

## Suggested prompts

- "Your discovery brief says the primary job is [JTBD]. Is that still the right north star?"
- "When you started this project, what was the one-sentence goal?"
- "What were the explicit boundaries — what was definitely IN scope and definitely OUT?"
- "If I showed this baseline to someone who joined the project yesterday, would they understand what you set out to do?"

## Exit condition
Baseline Profile is assembled and validated by the user. Contains at minimum: problem statement, success criteria, scope boundaries, and key constraints.

## Output
- Baseline Profile (structured north star document)
- Validation confirmation from user
