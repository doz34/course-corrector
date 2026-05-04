# Full Mode Example — Drift Report

## Session Context

- **Project**: Internal compliance dashboard for audit preparation
- **Domain**: internal-tools
- **DO Artifact**: `.discovery/2026-03-10-compliance-dashboard.md` (Structured, 4.4/5.0)
- **Days since artifact**: 56
- **Mode**: Full (artifact > 30 days, user reports concerns)
- **User**: Team lead, 8 weeks into build with 3 developers

---

## Phase 0: Check-in

Detected `.discovery/2026-03-10-compliance-dashboard.md` — Structured mode, internal-tools domain, scored 4.4/5.0.

User concern: "I think we're building the wrong thing. We started with a compliance dashboard but somehow we're building a general workflow engine."

Domain: **internal-tools** confirmed.
Mode: **Full** (artifact is 56 days old, user reports specific concerns about direction).

---

## Phase 1: Baseline

Extracted from DO artifact:

- **Problem statement**: "Compliance audit preparation takes the finance team 3 days per quarter. They manually gather evidence from 6 systems, cross-reference policy requirements, and generate reports in spreadsheets."
- **Primary JTBD**: When audit season arrives, I want to generate compliance reports automatically from connected systems, so I can avoid the 3-day manual scramble and reduce audit findings.
- **Success criteria**: (1) Audit prep reduced from 3 days to 4 hours, (2) Auto-generate evidence collection from 6 source systems, (3) 100% policy coverage map, (4) Export to auditor-ready format.
- **Scope IN**: Evidence collection automation, policy-to-control mapping, report generation, 6 system integrations.
- **Scope OUT**: Real-time monitoring, continuous compliance, non-finance audits.
- **Key constraint**: Must work with existing systems (no replacing source systems). Q3 audit deadline (12 weeks from start).

---

## Phase 2: Reality

User walkthrough:

- **Built so far**: "We built a workflow engine that routes tasks between teams. It handles task assignment, status tracking, and notifications. It's actually pretty powerful."
- **Decisions made**: "We decided to build a general-purpose task routing layer first, then add compliance-specific features on top. The team thought it would be more reusable."
- **What changed**: "The finance team started asking for custom workflow features beyond compliance — onboarding approvals, expense routing. We said yes to some of those."
- **Currently working on**: "Still building the workflow engine. Haven't started on evidence collection or policy mapping yet."

**Proactive drift detection**: Multiple flags:
1. "General-purpose task routing layer" — this is a different product than the compliance dashboard
2. "Finance team asking for non-compliance features" — scope expansion beyond original boundaries
3. "Haven't started on evidence collection" — 8 weeks in, core feature not started
4. Q3 audit deadline is now 4 weeks away

---

## Phase 3: Gap Analysis

### alignment-auditor + risk-sentinel (parallel)

**Alignment Assessment**

| Dimension | Score | Status | Key Gap |
|-----------|-------|--------|---------|
| Intent Fidelity | 1.5 | Off Track | Building a general workflow engine, not a compliance tool |
| Scope Adherence | 2.0 | Off Track | Onboarding and expense routing added; evidence collection not started |
| Constraint Integrity | 2.5 | Off Track | Q3 audit deadline in 4 weeks; core features not started |
| Success Trajectory | 1.0 | Off Track | Cannot meet any success criterion with current trajectory |
| JTBD Alignment | 2.0 | Off Track | Finance team's JTBD is audit prep, not general task routing |

**Alignment Score**: (1.5 × 0.25) + (2.0 × 0.20) + (2.5 × 0.20) + (1.0 × 0.20) + (2.0 × 0.15) = 0.375 + 0.40 + 0.50 + 0.20 + 0.30 = **1.78/5.0**

**Status**: Severe Drift

### risk-sentinel assessment

**Inaction risk**: Critical. Q3 audit is 4 weeks away. If the compliance dashboard is not ready, the finance team reverts to manual 3-day process. Team has spent 8 weeks building something that does not solve the original problem.

**Correction risk**: High. Pivoting back to compliance means the workflow engine work is partially wasted (or must be repurposed). Team morale may dip.

**Recommendation**: Inaction risk far exceeds correction risk. Act immediately.

---

## Phase 4: Drift Diagnosis

**drift-pathologist + trajectory-planner (parallel)**

### Drift Inventory

| # | Drift Item | Type | Root Cause | Intentionality | Severity | Health |
|---|------------|------|------------|----------------|----------|--------|
| 1 | Building workflow engine instead of compliance dashboard | Pivot Without Acknowledgment | Team found workflow engine more technically interesting | Accidental | Critical | Unhealthy |
| 2 | Onboarding and expense features added to scope | Scope Creep | Finance team requested; team said yes without scope review | Accidental | Major | Unhealthy |
| 3 | Evidence collection not started after 8 weeks | Priority Inversion | General infrastructure prioritized over domain-specific features | Accidental | Critical | Unhealthy |
| 4 | Q3 audit deadline not driving priorities | Constraint Erosion | No midpoint check-ins against original timeline | Accidental | Critical | Unhealthy |

### Pattern Analysis

**Systemic cause**: The team had no midpoint alignment check. Without a checkpoint against the original intent, the technically interesting workflow engine gradually replaced the compliance-focused build. This is a classic "interesting feature trap" — the team optimized for technical engagement rather than user value.

**Cascade**: Drift 1 (pivot to workflow) enabled Drift 2 (scope expansion to non-compliance) which caused Drift 3 (core features deferred) which led to Drift 4 (deadline ignored).

### Intervention Urgency

| Drift Item | Time to Irreversibility | Recommended Window |
|------------|------------------------|-------------------|
| Core features not started | Q3 audit in 4 weeks = hard deadline | Immediate |
| Workflow engine scope | Can be repurposed; not wasted yet | This week |
| Team direction | Each week of wrong direction compounds | Immediate |

---

## Phase 5: Correction

### Strategy Summary

| # | Gap | Strategy | Reasoning |
|---|-----|----------|-----------|
| 1 | Wrong product being built | Realign + Repurpose | Workflow engine can serve as evidence routing layer; redirect toward compliance |
| 2 | Scope expanded beyond compliance | Realign | Drop onboarding and expense features; refocus on compliance scope |
| 3 | Core features not started | Realign | Start evidence collection immediately using existing workflow routing |
| 4 | Deadline at risk | Escalate | Inform finance team lead about revised timeline; negotiate scope if needed |

### Prioritized Corrections

| # | Action | Strategy | Impact | Urgency | Owner | Timeline | Success Signal |
|---|--------|----------|--------|---------|-------|----------|----------------|
| 1 | Stop all non-compliance feature work | Realign | 5 | 5 | Team lead | This week | No commits on non-compliance features |
| 2 | Map workflow engine to evidence collection routing | Realign | 5 | 5 | Architect | This week | Design doc connecting workflow to compliance |
| 3 | Start evidence collection from first 2 systems | Realign | 4 | 5 | Backend dev | Week 2 | Evidence auto-collected from 2/6 systems |
| 4 | Inform finance team lead about revised scope | Escalate | 4 | 5 | Team lead | This week | Finance lead acknowledges revised plan |
| 5 | Build policy-to-control mapping (MVP) | Realign | 4 | 4 | Full stack dev | Week 3 | Top 20 policies mapped to controls |

### Rebaseline Draft (not recommended)

**Decision**: Do NOT rebaseline. The original intent was correct — the team drifted. Realigning is the right strategy. The workflow engine can be repurposed as the routing layer for evidence collection.

---

## Phase 6: Recalibration

**Drift Report generated** with:

- Alignment Score: 1.78/5.0 — **Severe Drift**
- Document Quality: 4.30/5.0
- Final Score (60/40): 2.81/5.0 — Below threshold

**Below-threshold protocol**: One clarification loop on Completeness (weakest dimension). After loop:

- Document Quality: 4.50/5.0
- Final Score: 2.89/5.0 — Still below threshold, delivered with quality warning.

**Note**: The low final score reflects the severe alignment. Document quality is strong, but the project is severely off track. This is an accurate representation.

**Next check**: 1 week (2026-05-13) — critical to verify course correction is happening.

**Correction Plan** also generated as standalone document due to severity.

---

## Key Takeaway

This is a textbook case of "Pivot Without Acknowledgment" — the team found the workflow engine more technically interesting and gradually stopped building the compliance dashboard. No malicious intent, just no alignment checkpoint. The workflow engine can be repurposed, so not all is lost, but 8 weeks of direction must be corrected in 4 weeks before the Q3 audit deadline.

> _Course Corrector v1 — Full Mode Example_
