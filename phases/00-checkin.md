# Phase 0: Check-in

## Goal
Intake the session. Detect whether Discovery Orchestrator artifacts exist, determine domain and mode, and set session scope.

## Entry condition
User invokes course-corrector with arguments or context about a project.

## Actions

1. **Parse the user's opening statement.** Look for project context, concerns, or specific drift signals.

2. **Look for Discovery Orchestrator artifacts.** Check for `.discovery/` directory in the current project root:
   - If found: glob for `.discovery/*.md` files.
   - Parse each artifact's Mode line, Domain line, Quality Score, and date.
   - Select the most recent artifact as the default north star.
   - If multiple artifacts exist, present them and ask: "I found [N] discovery artifacts. The most recent is [date] [mode] for [domain]. Is that your north star?"
   - If no artifacts: tell user we will work in manual-intent mode.

3. **Detect domain.** Scan artifacts or arguments for domain signals:
   - **software** (`adapters/software.md`): code, repo, API, database, deploy, feature, bug, refactor
   - **product-ux** (`adapters/product-ux.md`): users, UX, SaaS, conversion, retention, personas, churn
   - **ai-projects** (`adapters/ai-projects.md`): model, LLM, agent, prompt, RAG, fine-tune, embedding
   - **consulting** (`adapters/consulting.md`): client, stakeholder, business problem, diagnostic, proposal
   - **internal-tools** (`adapters/internal-tools.md`): team, process, workflow, automation, ops, compliance
   - **personal** (`adapters/personal.md`): should I, career, decision, life, feel stuck, considering

4. **Assess mode** using these signals:
   - User says "quick"/"pulse"/"checkup" → Quick
   - User says "full"/"deep"/"audit" → Full
   - DO artifact exists and < 30 days old → Quick
   - DO artifact exists and > 30 days old → Full
   - No DO artifact → Full
   - User reports specific concerns ("off track", "drifting") → Full
   - When ambiguous: ask "Quick pulse check or full alignment audit?"

5. **State session parameters.** Announce: detected domain, artifact status, selected mode, and planned phase sequence. Ask user to confirm or adjust.

6. **Check for immediate blockers.** Ask if there are hard deadlines, critical decisions pending, or stakeholder changes that affect the session.

## Suggested prompts

- "I found [N] discovery artifacts in `.discovery/`. The most recent is [date] [mode] for [domain]. Is that your north star?"
- "No prior discovery artifacts found. We'll establish your project's original intent together. What was the goal when you started?"
- "Quick pulse check or full alignment audit?"
- "Any hard deadlines or critical decisions I should know about?"

## Exit condition
North star source is confirmed (DO artifact or manual intent), domain is detected, mode is selected, route is announced, and any immediate blockers are recorded.

## Output
- Domain classification (one of six categories)
- Mode selection (Quick / Full)
- North star source reference (artifact path or "manual")
- Planned phase sequence
- List of immediate blockers (if any)
