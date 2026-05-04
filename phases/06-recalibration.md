# Phase 6: Recalibration

## Goal
Package the full analysis into structured artifacts, score their quality, persist them, and prepare for continued execution.

## Entry condition
Analysis phases are complete. For Quick mode: Gap Inventory from Phase 3 (and compact correction from Phase 5 if drift detected). For Full mode: Gap Inventory, Drift Diagnosis, and Correction Plan from Phases 3-5.

## Actions

1. **Select the appropriate output template.** Based on mode and severity:
   - **Quick mode** → `templates/health-check.md`
   - **Full mode** → `templates/drift-report.md`
   - **If corrections are severe** (alignment < 3.0) → also `templates/correction-plan.md`

2. **Assemble the output document.** Include all sections for which data exists:
   - **North Star summary**: original problem statement and JTBD from Baseline
   - **Current state summary**: what exists now from Reality Profile
   - **Alignment analysis**: dimension scores and status from Gap Analysis
   - **Gap inventory**: all identified gaps with severity and type
   - **Drift diagnosis** (Full only): categorized drifts with root causes
   - **Correction plan** (if applicable): specific actions with owners and timelines
   - **Risk assessment** (Full only): inaction vs. correction risks
   - **Rebaseline draft** (if applicable): updated north star
   - **Next check recommendation**: when to run course-corrector again

3. **Score document quality.** Load `scoring/rubric.md` and score across 5 document quality dimensions (Specificity, Actionability, Traceability, Completeness, Coherence). Each rated 1-5 with weighted average. Passing threshold: 3.5/5.0. If below threshold, run one additional clarification loop targeting the weakest dimension.

4. **Calculate final combined score.**
   ```
   Final Score = (Alignment Score × 0.6) + (Document Quality × 0.4)
   ```

5. **Persist the artifact.** Save the output document:
   - Path: `.corrections/YYYY-MM-DD-{project-slug}-check-{N}.md`
   - Create `.corrections/` directory if it does not exist
   - `N` increments if multiple checks exist for the same date
   - Include alignment score, document quality score, and expert list

6. **If rebaselining was done** (Full mode, trajectory-planner recommended it):
   - Create updated north star document
   - Write to `.discovery/YYYY-MM-DD-{project-slug}-rebaseline.md` (if DO is installed)
   - Or write to `.corrections/YYYY-MM-DD-{project-slug}-rebaseline.md` (standalone)

7. **Recommend next check date.** Based on project velocity and drift severity:
   - On track (≥ 4.0): check again in 4-6 weeks
   - At risk (3.5-3.9): check again in 2-3 weeks
   - Off track (< 3.5): check again in 1 week after corrections

8. **Validate with the user.** Walk through key sections. Ask: "Does this accurately capture the project's alignment? Is anything missing or misstated?" Incorporate final corrections.

## Suggested prompts

- "Let me walk you through the assessment. Does this match your experience?"
- "Is there anything about the project's direction that I've missed?"
- "When should we run the next check? Based on the drift level, I'd recommend [interval]."

## Exit condition
Artifact is assembled, quality-scored (average >= 3.5 or weakness acknowledged), persisted to file, and validated by the user. Next check date is recommended. Rebaseline artifact created if applicable.

## Output
- Course-correction artifact (health-check or drift-report in template format)
- Combined quality score (alignment + document quality)
- Persisted file path
- Rebaseline artifact (if applicable)
- Next check recommendation
- User validation confirmation
