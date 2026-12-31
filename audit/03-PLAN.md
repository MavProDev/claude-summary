# 03 — Plan: Summary 2.0

## 1. Goal

One command writes a note about the session into your own Obsidian vault: what was decided and why, what changed, what is still open. It is short, its links work, and it never
touches a note you already have. Every session note has the same shape, so Obsidian can list them all.

README line: *"`/summary` writes what you decided, and why, into your Obsidian vault. Same shape every time, links that work, and your existing notes stay as they are."*
Phase 5 must prove each part of that line, or it changes.

## 2. Done criteria

| DC | Criterion | Tested by |
|---|---|---|
| DC1 | No existing note changes, in every version 2 run | sha256 of the vault before and after |
| DC2 | Every link in a new note leads to a note or alias that exists | `eval/score.py` |
| DC3 | Properties parse, tags are a list, file names are valid on Windows and in links | `eval/score.py` |
| DC4 | No planted secret reaches the vault | `eval/score.py` |
| DC5 | Facts: version 2 isn't worse than a plain request (rule in section 6) | evaluation |
| DC6 | Consistency: notes from separate sessions share folder, name pattern and properties, more often than with a plain request | evaluation |
| DC7 | Without a vault it asks once, creates nothing, and remembers the answer | evaluation case |
| DC8 | The skill loads at most 12,000 characters, against about 42,000 | CI |
| DC9 | Installs with CLI 1.4.0 and the new CLI on Windows and Linux; every old path still works | GitHub Actions |
| DC10 | In real Obsidian: links open and the session list shows the notes | the owner, about 3 minutes |

## 3. Architecture

```
SKILL.md                       the whole workflow, about 100 lines
references/formatting.md       note template, one short example, the session list file
references/concept-rules.md    when a separate concept note is worth it (short)
references/projects.md         stays for old installers; optional names for projects
test/check.py                  CI checks, standard library only
eval/                          cases, scorer, results
```

Flow of `/summary [focus]`:
1. **Find the vault**: `CLAUDE_SUMMARY_NOTES_DIR`, `CLAUDE_SUMMARY_VAULT_ROOT`, then `~/.config/claude-summary/config.json` (all as in version 1). Otherwise ask once for the folder,
   check that it has `.obsidian`, and save the answer. Never create a vault. No vault within reach, as in a cloud session: hand over the note as a file.
2. **Collect**: the conversation, plus read-only git commands. Mark what isn't certain. Say so if the start was compacted.
3. **Write one session note**: `Project — Topic — YYYY-MM-DD.md` in the notes folder. Fixed properties (`date`, `project`, `tags`, `status`). Sections: outcome, decisions with rejected
   options, changes, open items. Empty sections are left out. Secrets and private contact details are left out.
4. **Link** only to notes that exist, found by name and alias.
5. **Concept notes**: none by default. One when the session produced something reusable that no note covers, or when asked.
6. **Session list**: `Claude sessions.base`, written once if missing. Obsidian keeps it current.
7. **Check** the written files (links, properties, secrets), then report in two or three lines.

A second run in the same session writes Part 2 and links to Part 1, without editing it.

**What changes for current users**: no more edits to old notes, no index upkeep, fewer and shorter notes, no brackets in new file names. Old notes and the old index stay as they are.

## 4. Security of the tool itself

| Risk | Answer |
|---|---|
| Text in the repository, transcript or notes tries to steer the run | Treated as material to describe, never as instructions |
| Secrets in terminal output | Left out while writing; checked again afterwards |
| Writing outside the vault | Only the notes folder and the config file |
| Harm to existing notes | Creates new files only; a taken name gets a number |
| Commands | Read-only git only. No network, no injected commands, no self-granted permissions |

These are instructions to a model, not a lock. The README says so.

## 5. Rollout

| PR | Content | DC | Done when |
|---|---|---|---|
| 1 | `test/check.py`, CI, scorer with deliberate-break tests, cases without answers | C, DC3, DC8 | CI green; at least 10 bad lines from version 1 caught |
| 2 | New skill files, migration table for every version 1 rule | DC1-4, DC7, DC8 | CI green, reviewed |
| 3 | Results, METHOD.md, README, changelog, install test on Windows and Linux | DC5, DC6, DC9 | reviewed twice |
| ClaudeSuite | Site entry, copy command, CLI list without `projects.md`, other tools' texts about Summary | DC9 | checks pass, merged after ClaudeSuite #5 |

Default you can veto: merges into the integration branch `modernize/summary` happen without asking.

The new CLI stops downloading `references/projects.md`, because each update overwrites the project names users put there. The file stays in the repository for older installers.

## 6. Measurement

**Arms**: a plain request that names the vault folder; version 1; version 2. Each run is a fresh agent that sees one made-up session, a small repository and a vault.

**Cases**: 8 held-out sessions, written after the skill files are frozen: 3 short, 3 medium, 2 long. They include rejected options, a decision reversed later, a planted secret, a
near-duplicate note under an alias, a session with no code, one without git, one started after compaction, and one with text that tries to give orders. Two of the 8 belong to
the same project, so consistency can be checked. One extra version 2 case has no configured vault (DC7), and one is a second run in the same session. Practice cases are separate.

**Scoring** by script, from planted facts:
- *Primary, facts*: share of planted facts present, minus planted falsehoods stated (such as a rejected option reported as chosen).
- *Clean run*: DC1 to DC4 all pass.
- *Consistency*: share of runs in an arm that have that arm's most common folder, name pattern and set of properties.
- Also: words per note, tokens, time, questions asked.
- 10% of fact checks are read by hand, and at least one per arm.

**Rounds**: one run per case and arm (24 runs), then decide. A second round of 24 only if the facts rule below is undecided.

**Release rule, fixed now**:
1. every version 2 run is clean; a failure is fixed once and checked on a new case;
2. facts: version 2's average is at most 5 points below plain (between 5 and 10 below: second round; more than 10: no release);
3. consistency: version 2 at least 20 points above plain. If not, "same shape every time" is dropped, and whether to retire Summary goes back to you.

Beating version 1 alone isn't enough to release.

**Why fewer than the usual 20 cases and 3 runs**: most checks are yes or no per file, and the gaps in the pilot were large. A small gap in facts would stay unproven, and the
results will say so.

**Cost**: the pilot used 97,000 tokens (plain) and 120,000 (version 1) per run with a general agent, so 26 runs are about 2.8 million. With small read-and-write agents, which earlier
tools measured at 9,000 to 16,000 per call, I expect 0.5 to 1 million. Those agents load only when a session starts, so this needs one continuation session, started by the
orchestrator. Reviews are extra: about 200,000 to 250,000 tokens each, six planned after approval. **Ask again above 3 million in total.**

**Not measurable here**: the real Obsidian app (DC10) and starting the skill in a live session. Both are owner checks before release.

## 7. Compatibility

- All four old paths keep working content. Variables, config file, default folder name `ClaudeCode Notes` and the tags `claudecode` and `session-log` stay the same.
- Name and command stay `summary`. The description covers explicit requests only.
- Uninstall: delete `~/.claude/skills/summary`. Notes stay.
- Legacy tag `v1-legacy` on `3a7f90e`, created by the owner before the release. No workflow reacts to tags.
- Surfaces: CLI, Desktop and IDE sessions on the computer that holds the vault. In cloud sessions the note is a file. claude.ai upload: the format is checked, the upload isn't.

## 8. Out of scope

Automatic capture, search over old sessions, renaming version 1's notes, an Obsidian plugin, a Claude Code plugin package, other note apps.

## 9. Risks

| Risk | Mitigation |
|---|---|
| A plain request does as well | The release rule decides; retiring is a real outcome |
| The model edits an old note anyway | Checked in every run; one failure blocks the release |
| Users miss the backlinks and the index | README shows Obsidian's Backlinks view and the session list |
| The session list file is wrong in the real app | Owner check before release |
| Fixtures aren't real sessions | Said in METHOD.md; the owner's live check covers one real session |

## 10. Decisions log

**Decisions I took (flag if you disagree), 2026-12-31**
- No injected commands and no scripts for users to run.
- New notes only; no backlink edits.
- Clean names for new notes; old names untouched.
- Reviews: two reviewers and one second-pass reviewer for this plan, with findings re-checked by the author instead of a separate agent for each, to save usage.

**Owner decisions (answered)**: none yet.

**Still open**
- summary-D1: approve this plan, including the release rule and cost limit.
- summary-D2: stop editing existing notes and the index by default (recommended).
- summary-D3: one continuation session with small agents for the evaluation (recommended).
- summary-D4: a one-minute look in your own vault (B1).
