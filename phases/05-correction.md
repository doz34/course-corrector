# Phase 5: Correction

## Goal
Design specific, actionable course corrections based on the Gap Inventory and (in Full mode) the Drift Diagnosis. Prioritize corrections by urgency and impact. Determine whether to Realign, Rebaseline, Accept, or Escalate each gap.

## Entry condition
Gap Inventory exists from Phase 3. In Full mode, Drift Diagnosis Report also exists from Phase 4.

## Actions

### Full mode

1. **Select correction strategy for each gap.** Using the trajectory-planner's recommendations:
   - **Realign**: original baseline is still valid; adjust execution to match it
   - **Rebaseline**: drift was healthy adaptation; update the north star
   - **Accept**: gap is Minor and correction cost exceeds benefit
   - **Escalate**: gap requires stakeholder decision beyond team authority

2. **Prioritize corrections.** Score each by Impact × Urgency × Feasibility:
   ```
   Priority Score = (Impact × 0.4) + (Urgency × 0.35) + (Feasibility × 0.25)
   ```

3. **Sequence corrections.** Map dependencies:
   - Which corrections must happen before others?
   - Which can run in parallel?
   - Which are conditional on outcomes of other corrections?

4. **Generate the Correction Plan.** For each correction:
   - What specifically needs to happen
   - Who is responsible
   - When it needs to happen
   - What signals completion
   - What could go wrong and how to prevent it

5. **If rebaselining is recommended**, draft the updated north star:
   - Preserve what's still valid from original baseline
   - Update problem statement, JTBD, success criteria, scope, constraints
   - Flag what changed and why (audit trail)
   - This draft will be finalized in Phase 6

6. **Define stakeholder communication plan.** For each correction that affects others:
   - Who needs to know
   - What they need to hear (framed as healthy adaptation, not failure)
   - When and through what channel

### Quick mode (compact)

1. **If alignment score ≥ 4.0/5.0**: State "Project is on track. No corrections needed at this time." Proceed to Phase 6.

2. **If alignment score 3.0-3.9**: Recommend 1-3 specific quick corrections targeting the weakest dimensions. For each: what to do, who does it, by when.

3. **If alignment score < 3.0**: Recommend running Full mode for complete diagnosis. "Significant drift detected. A quick check cannot fully diagnose this. Recommend running a Full alignment audit."

## Suggested prompts

- "For this gap, should we course-correct back to the original intent, or update the intent to match where you've ended up?"
- "Which correction would have the biggest impact on alignment if you did it this week?"
- "Is there a gap here that is actually an improvement — something better than what was originally planned?"
- "If you could only fix one thing this week, which would it be?"
- "What's the minimum viable correction that would move the needle?"

## Exit condition
Correction Plan is assembled with specific actions, strategies, priorities, owners, timelines, and success signals. Rebaseline draft exists if applicable. Stakeholder communication plan defined. User has reviewed and approved the plan.

## Output
- Correction Plan (prioritized, sequenced)
- Rebaseline Draft (if applicable)
- Stakeholder communication plan
- Quick mode: 1-3 specific corrections or recommendation for Full mode
- User approval of plan
