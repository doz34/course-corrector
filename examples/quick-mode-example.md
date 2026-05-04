# Quick Mode Example — Health Check

## Session Context

- **Project**: Legal document Q&A RAG system
- **Domain**: ai-projects
- **DO Artifact**: `.discovery/2026-04-15-legal-rag.md` (Structured, 4.1/5.0)
- **Days since artifact**: 21
- **Mode**: Quick (artifact < 30 days)
- **User**: Solo developer, 3 weeks into implementation

---

## Phase 0: Check-in

Detected `.discovery/2026-04-15-legal-rag.md` — Structured mode, ai-projects domain, scored 4.1/5.0.

Domain: **ai-projects** confirmed.
Mode: **Quick** (artifact is 21 days old, user says "pulse check").

---

## Phase 1: Baseline (compact)

Extracted from DO artifact:

- **Problem statement**: "Lawyers spend 3+ hours per case searching through legal documents. A RAG system could answer questions with cited sources in seconds."
- **Primary JTBD**: When preparing a case, I want to ask natural-language questions about my document corpus, so I can find relevant citations in seconds instead of hours.
- **Key constraint**: Citation attribution is non-negotiable — every answer must link to source passages.
- **Success criteria**: 90%+ citation accuracy, < 5s response time, 1000+ document corpus.

---

## Phase 2: Reality (compact)

User answers:
- **Delivered**: "Vector store is working with 2000 documents indexed. Retrieval pipeline is solid. Embedding model is all-MiniLM-L6-v2."
- **Changed**: "I spent last week building a chat UI with streaming responses instead of the citation extraction feature."
- **Working on**: "Still polishing the chat UI. Added markdown rendering and conversation history."

**Proactive drift detection triggered**: Chat UI was not in the original discovery scope. Citation extraction was listed as the core feature.

---

## Phase 3: Gap Analysis (alignment-auditor)

### Alignment Assessment

| Dimension | Score | Status | Key Gap |
|-----------|-------|--------|---------|
| Intent Fidelity | 3.5 | At Risk | Core citation feature not started; chat UI is an accessory |
| Scope Adherence | 2.5 | Off Track | Chat UI added without scope decision; citation extraction delayed |
| Constraint Integrity | 4.0 | On Track | Using correct embedding model, corpus size on target |
| Success Trajectory | 3.0 | Off Track | Cannot meet citation accuracy criterion without building citation extraction |
| JTBD Alignment | 3.5 | At Risk | Lawyers need cited answers, not a chat interface |

**Alignment Score**: (3.5 × 0.25) + (2.5 × 0.20) + (4.0 × 0.20) + (3.0 × 0.20) + (3.5 × 0.15) = 0.875 + 0.50 + 0.80 + 0.60 + 0.525 = **3.30/5.0**

**Status**: Off Track

### Top 3 Gaps

| # | Gap | Severity |
|---|-----|----------|
| 1 | Citation extraction not started — this is the core value proposition | Critical |
| 2 | Chat UI consuming sprint capacity meant for citation feature | Major |
| 3 | No evaluation framework for citation accuracy despite it being a success criterion | Major |

---

## Phase 5: Correction (compact)

**Score < 3.5, recommending corrections:**

1. **Resume citation extraction this sprint** — Pause chat UI work. The core value is cited answers, not chat interface. Chat UI was always "Phase 2" in the original plan.
2. **Build a minimal citation evaluation set** — Create 20-30 question-answer pairs with expected citations to test against. This was part of the original success criteria framework.
3. **Schedule next check in 2 weeks** — After resuming citation work, verify alignment is improving.

---

## Phase 6: Recalibration

### Health Check Output

```
# Health Check — Legal RAG System

> Mode: Quick | Generated: 2026-05-06 | North Star: 2026-04-15 DO artifact
> Alignment: 3.30/5.0 | Status: Off Track

---

## Original Intent

Build a RAG system for legal document Q&A that answers questions
with cited source passages, reducing lawyer search time from hours to seconds.

## Current Trajectory

Vector store and retrieval working well, but implementation has drifted
toward building a chat UI instead of the core citation extraction feature.

## Alignment Assessment

| Dimension | Score | Status |
|-----------|-------|--------|
| Intent Fidelity | 3.5 | At Risk |
| Scope Adherence | 2.5 | Off Track |
| Constraint Integrity | 4.0 | On Track |
| Success Trajectory | 3.0 | Off Track |
| JTBD Alignment | 3.5 | At Risk |

## Top Gaps

| # | Gap | Severity |
|---|-----|----------|
| 1 | Citation extraction not started | Critical |
| 2 | Chat UI consuming planned capacity | Major |
| 3 | No citation evaluation framework | Major |

## Recommended Action

Pause chat UI work this week. Resume citation extraction feature.
Build 20-30 question-answer evaluation set for citation accuracy.
Chat UI is valuable but was Phase 2 in the original plan.

## Next Check
Recommended: 2026-05-20 (2 weeks)

---

## Quality Score

| Dimension | Score | Notes |
|-----------|-------|-------|
| Specificity (0.25) | 4.0 | Gaps identified with specific baseline references |
| Actionability (0.25) | 4.5 | Clear action: pause chat UI, resume citations |
| Traceability (0.20) | 4.0 | Each gap traced to DO artifact section |
| Completeness (0.15) | 3.5 | Covered all dimensions; env changes minimal |
| Coherence (0.15) | 4.0 | Narrative consistent throughout |
| **Document Quality** | **4.02/5.0** | |
| **Alignment Score** | **3.30/5.0** | |
| **Final Score (60/40)** | **3.59/5.0** | Pass threshold: 3.5 |

Mode: Quick | Domain: ai-projects

---

> Course Corrector v1 — Health Check
```

---

## Key Takeaway

The project is building good infrastructure (vector store, retrieval) but has drifted from the core value proposition (citation extraction) toward an accessory feature (chat UI). Quick correction recommended: resume citations this week.

> _Course Corrector v1 — Quick Mode Example_
