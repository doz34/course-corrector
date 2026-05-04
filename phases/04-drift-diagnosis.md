# Phase 4: Drift Diagnosis

## Goal
Understand WHY drift occurred. Categorize drift types, identify root causes, assess intentionality, and determine intervention urgency. This phase runs only in Full mode.

## Entry condition
Gap Inventory is assembled from Phase 3 with categorized, severity-scored gaps.

## Actions

1. **Spawn expert agents for drift diagnosis.**
   - **Full mode only**: drift-pathologist + trajectory-planner (2 agents, parallel)

2. **Expert delegation pattern:**
   ```
   For each expert:
     1. Use Agent tool with subagent_type="general-purpose"
     2. Pass: Gap Inventory + Baseline Profile + Reality Profile + instruction to read experts/{expert}.md
     3. Expert analyzes from their specialized perspective
     4. Collect structured report
   ```

3. **Collect structured diagnosis reports** from both experts:
   - **drift-pathologist**: drift types, root causes, intentionality assessment, pattern analysis, intervention urgency
   - **trajectory-planner**: correction strategies per gap, prioritization, sequencing, success signals

4. **Synthesize into Drift Diagnosis Report.** Cross-reference:
   - Merge overlapping findings
   - Resolve contradictions (if pathologist says accidental but planner says rebaseline)
   - Identify systemic patterns across all drift items
   - Determine which drifts are healthy adaptation vs. negligent drift

5. **Classify each drift item:**
   - **Type**: Scope Creep / Priority Inversion / Constraint Erosion / Pivot Without Acknowledgment / Environment Drift / Technical Drift / Stakeholder Drift
   - **Root cause**: Unclear requirements / Changing priorities / New information / Resource constraints / Technical discoveries / Stakeholder changes / Enthusiasm bias
   - **Intentionality**: Deliberate (healthy) / Accidental (unhealthy)
   - **Severity**: Critical / Major / Minor
   - **Intervention urgency**: Immediate / Soon / Monitorable

6. **Present diagnosis to user.** Show the drift inventory with classifications and the pattern analysis. Ask: "Does this diagnosis match your understanding of what happened? Are we reading the situation correctly?"

## Suggested prompts

- "Was this drift deliberate — did you choose to change direction? Or did it happen gradually without a conscious decision?"
- "Which of these gaps are because the world changed, and which are because the project changed?"
- "Is there a pattern here? Do these drifts share a common cause?"
- "Has anyone on the team noticed this drift before? What happened when they raised it?"

## Exit condition
All drift items are classified by type, root cause, intentionality, severity, and intervention urgency. Pattern analysis identifies any systemic causes. User has confirmed the diagnosis is accurate.

## Output
- Drift Diagnosis Report
  - Drift Inventory (classified, severity-scored)
  - Pattern analysis (systemic causes)
  - Intervention urgency timeline
  - Diagnosis summary (healthiest drift, most dangerous drift, systemic pattern)
- User validation of diagnosis
