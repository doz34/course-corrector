# Course Corrector — Scoring Rubric

## Overview

Course Corrector uses a dual-track scoring system. The **Alignment Score** measures the project's health (how well reality matches intent). The **Document Quality Score** measures the report's quality (how well the artifact communicates findings). These are combined into a single Final Score.

## Track 1: Alignment Score

Measures the project's directional health. Scored by the alignment-auditor based on gap analysis.

| Dimension | Weight | Measures | Rating Scale |
|-----------|--------|----------|--------------|
| Intent Fidelity | 0.25 | Does current work still serve the original problem statement? | 1-5 |
| Scope Adherence | 0.20 | Is the project working on what it said it would work on? | 1-5 |
| Constraint Integrity | 0.20 | Are non-negotiable constraints still being honored? | 1-5 |
| Success Trajectory | 0.20 | Are success criteria on track to be met? | 1-5 |
| JTBD Alignment | 0.15 | Is the primary Job To Be Done still being served? | 1-5 |

**Calculation:**
```
Alignment Score = (Intent Fidelity × 0.25) + (Scope Adherence × 0.20)
                + (Constraint Integrity × 0.20) + (Success Trajectory × 0.20)
                + (JTBD Alignment × 0.15)
```

**Rating scale:**
- **5**: Perfect alignment — reality exactly matches intent across this dimension
- **4**: Minor gaps — mostly aligned with small, manageable deviations
- **3**: Notable gaps — meaningful drift that requires attention
- **2**: Significant gaps — material misalignment that threatens project success
- **1**: Severe misalignment — this dimension has fundamentally diverged from intent

**Interpretation:**
| Score Range | Status | Interpretation |
|-------------|--------|----------------|
| 4.0 – 5.0 | On Track | Minor adjustments only. Project is healthy. |
| 3.5 – 3.9 | At Risk | Corrections recommended. Drift is developing. |
| 3.0 – 3.4 | Off Track | Corrections required. Drift is significant. |
| < 3.0 | Severe Drift | Major intervention needed. Consider re-discovery. |

## Track 2: Document Quality Score

Measures the quality of the course-correction artifact itself. Uses the same 5D framework as Discovery Orchestrator for compatibility.

| Dimension | Weight | Measures | Rating Scale |
|-----------|--------|----------|--------------|
| Specificity | 0.25 | Are gaps and corrections precise and measurable? | 1-5 |
| Actionability | 0.25 | Can the reader act immediately without further clarification? | 1-5 |
| Traceability | 0.20 | Is every gap traced to specific baseline vs reality evidence? | 1-5 |
| Completeness | 0.15 | Are all relevant drift dimensions covered? | 1-5 |
| Coherence | 0.15 | Is the narrative internally consistent? | 1-5 |

**Calculation:**
```
Document Quality = (Specificity × 0.25) + (Actionability × 0.25)
                 + (Traceability × 0.20) + (Completeness × 0.15)
                 + (Coherence × 0.15)
```

**Rating scale:**
- **5**: Exceptional — every gap is precise, traceable, and actionable
- **4**: Strong — findings are clear and well-supported
- **3**: Adequate — meets basic needs but could be sharper
- **2**: Inadequate — gaps are vague, untraceable, or not actionable
- **1**: Missing — critical sections absent or unusable

## Combined Final Score

```
Final Score = (Alignment Score × 0.6) + (Document Quality × 0.4)
```

**Why 60/40 weighting**: The alignment score is the primary value of course-corrector. If alignment is miscalculated, document quality does not matter. But poor document quality means the correction cannot be executed, so it gets substantial weight.

## Quality Gate

**Passing threshold**: Final Score >= 3.5/5.0

**Below-threshold protocol**: If Final Score < 3.5:
1. Identify the weakest-scoring dimension (alignment or document quality)
2. Run one additional clarification loop targeting that dimension
3. Re-score the affected track
4. Recalculate Final Score
5. If still below after one loop, deliver with quality warning noting the weakness

## Self-Assessment Protocol

Before finalizing the score, verify:
- Each dimension score is supported by specific evidence in the artifact
- No dimension was scored based on gut feeling alone
- The gap inventory contains entries for every dimension scoring < 4
- The correction plan addresses every Critical and Major gap
- Score interpretation is consistent with the artifact's narrative
