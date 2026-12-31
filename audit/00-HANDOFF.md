# 00 — Handoff: Summary modernization (tool 4 of 7)

Resumable record. A fresh session starts at "How to resume".

## Phase table

| Phase | Status + date | Output |
|---|---|---|
| 1 Audit | done 2026-12-31 | `audit/01-AUDIT.md`, `audit/evidence/repro-v1.sh`, pilot |
| 2 Research | done 2026-12-31 | `audit/02-RESEARCH.md`, `audit/evidence/sources.md` |
| 3 Plan | reviewed three times (two reviewers, a second pass, the orchestrator's check) and revised 2026-12-31; waiting for the owner's approval | `audit/03-PLAN.md`, `audit/reviews/` |
| 4 to 7 | not started | |

## Open PRs

| Branch | Base | PR | State | Next step |
|---|---|---|---|---|
| `modernize/summary-audit` | `master` | #1 | draft, no CI yet | the owner's approval, then retarget to `modernize/summary` and merge there |

## Key facts

| Fact | Source |
|---|---|
| `master` at `3a7f90e`; the only branch; no PRs, issues, tags or CI runs before this work | git, GitHub API, 2026-12-31 |
| ClaudeSuite `master` at `5f33cc6`, CLI 1.4.0, PR #5 (Snapshot) open: merge ours after it | git, npm, 2026-12-31 |
| The CLI downloads `SKILL.md` and three files in `references/`, overwriting what is there | ClaudeSuite `cli/index.js` |
| Version 1 loads about 42,000 characters | `wc -m` |
| Pilot, one run each: plain 97,354 tokens, version 1 119,734 | agent usage, 2026-12-31 |
| Tokens used by agents up to the plan: about 0.71 million (pilot 0.22, reviews 0.49) | agent usage, 2026-12-31 |
| Subagents can't start subagents here (`CLAUDE_CODE_MAX_SUBAGENT_SPAWN_DEPTH=1`); not probed, because version 2 starts none | environment variable, 2026-12-31 |
| An agent file added during a session isn't found here (two tries, 15 seconds apart), although the docs say it reloads. `.gitignore` excludes `.claude/`, so the agent file needs `git add -f` on its branch | tried 2026-12-31 |
| Session depth 3 of 8 | session info |
| Program prompt: user events `1872708b-5481-4da6-9469-a40e5f092ee1` (part 1) and `c08c9856-0706-49b8-8385-9711a55d053a` (part 2) of the first Summary session, `session_01JVdCbYXi9RfyANoZTn2XhA` | session events |

## Owner decisions

Waiting: summary-D1 to D5 (`03-PLAN.md` section 10).

## Environment

`sh audit/evidence/repro-v1.sh <folder with version 1>` needs git, curl and Python with PyYAML. Commits: author MavProDev with the GitHub noreply address, no AI trailers.
Network: see `CLAIMS-AND-LIMITS.md` section A.

## Owner actions

None yet. Later: the tag `v1-legacy` on `3a7f90e`, a look at the notes in Obsidian, the merges if needed.

## Program ledger

Written at the end.

## How to resume

> You are the Summary session (4 of 7), continuing. Recover the program prompt with `get_event` from `session_01JVdCbYXi9RfyANoZTn2XhA`: events
> `1872708b-5481-4da6-9469-a40e5f092ee1` (part 1) and `c08c9856-0706-49b8-8385-9711a55d053a` (part 2). Then `git fetch origin`, `git checkout modernize/summary-audit`, and read
> `audit/00-HANDOFF.md` and `audit/03-PLAN.md`. Set git's name and noreply address before the first commit. Next step: the first unfinished row of the phase table.
