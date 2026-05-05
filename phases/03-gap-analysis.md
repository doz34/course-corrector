# Phase 3: Gap Analysis

## Goal
Compare Baseline Profile against Reality Profile to identify specific alignment gaps. This is the core analytical phase where expert agents measure the distance between intent and reality.

## Entry condition
Both Baseline and Reality Profiles are assembled from Phases 1-2.

## Actions

1. **Spawn expert agents for alignment analysis.**
   - **Quick mode**: alignment-auditor only (1 agent)
   - **Full mode**: alignment-auditor + risk-sentinel (2 agents, parallel)

2. **Expert delegation pattern:**
   ```
   For each needed expert:
     1. Use Agent tool with subagent_type="general-purpose"
     2. Pass: Baseline Profile + Reality Profile + instruction to read experts/{expert}.md
     3. Expert analyzes from their specialized perspective
     4. Collect structured report
   ```

3. **Collect structured gap reports** from all experts. Each report follows the expert's defined output format.

4. **Synthesize into unified Gap Inventory.** Cross-reference findings:
   - Merge overlapping gaps identified by multiple experts
   - Resolve any contradictions between expert assessments
   - Assign unified severity scores (Critical/Major/Minor)
   - Categorize each gap by type: Scope / Priority / Constraint / Pivot / Environment

5. **Calculate preliminary alignment score.** Using the alignment-auditor's dimensional scores:
   ```
   Alignment Score = (Intent Fidelity × 0.25) + (Scope Adherence × 0.20)
                   + (Constraint Integrity × 0.20) + (Success Trajectory × 0.20)
                   + (JTBD Alignment × 0.15)
   ```

6. **Present findings to user.** Show the alignment score, dimension breakdown, and top 3-5 gaps. Ask: "Does this match your experience? Are we seeing the same picture?"

## Suggested prompts

- "Comparing where you intended to be versus where you are — what jumps out at you?"
- "Is anything in the current state that would surprise the version of you who wrote the original plan?"
- "Does this gap analysis match your gut feeling about the project?"

## Exit condition
Gap Inventory is assembled with categorized, severity-scored gaps. User has confirmed the analysis matches their perception. Alignment score is calculated.

## Output
- Gap Inventory (categorized, severity-scored)
- Alignment score (preliminary, on 5 dimensions)
- Dimension status breakdown
- User validation of findings
