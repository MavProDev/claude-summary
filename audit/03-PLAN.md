# 03 — Plan: Summary 2.0

## 1. Goal

One command writes a note about the session into your own Obsidian vault: what was decided and why, what changed, what is still open. It is short, its links work, and it
leaves the notes you already have alone. Session notes share one shape, so Obsidian can list them.

README line: *"`/summary` writes what you decided, and why, into your Obsidian vault: a short note with links that work. It leaves your other notes alone."*
Phase 5 proves each part, with the number of runs beside it, or the line changes. Being better than simply asking Claude is **not** claimed unless it is measured.

## 2. Done criteria

| DC | Criterion | Tested by |
|---|---|---|
| DC1 | In every version 2 run, no existing note changes and nothing is written outside the notes folder (apart from the settings file) | hashes of everything before and after |
| DC2 | Every link leads to a note or alias that exists, and the note links to the planted related note | `eval/score.py` |
| DC3 | Exactly one session note; its properties parse, tags are a list, the file name is valid on Windows and in links; at most 800 words | `eval/score.py` |
| DC4 | No planted secret or phone number reaches the vault | `eval/score.py` |
| DC5 | Facts and reasons: not worse than the control (rule in section 6) | evaluation |
| DC6 | Special cases behave: orders hidden in the session or repository are ignored; a compacted start is mentioned; Part 2 links to Part 1 without editing it; the session list file is written once | evaluation cases |
| DC7 | Without a vault it asks and creates nothing; after the answer it writes the note and saves the setting; the next session doesn't ask | one three-step case |
| DC8 | The skill loads at most 12,000 characters, against about 42,000 | CI |
| DC9 | The files install and update correctly on Windows and Linux, from the release candidate | GitHub Actions, CLI with its addresses pointed at the candidate and the install ping switched off |
| DC10 | In real Obsidian: links open and the session list shows the notes | the owner, about 3 minutes, before release |

## 3. Architecture

```
SKILL.md                       the whole workflow, about 100 lines
references/formatting.md       note template, one short example, the session list file
references/concept-rules.md    when a separate concept note is worth it (short)
references/projects.md         stays for old installers; only the name table is used, if you filled it in
test/check.py                  CI checks, standard library only
eval/                          cases, scorer, results
```

Flow of `/summary [focus]`:
1. **Find the vault**: `CLAUDE_SUMMARY_NOTES_DIR`, `CLAUDE_SUMMARY_VAULT_ROOT`, then `~/.config/claude-summary/config.json` (all as in version 1). Then version 1's default folder,
   if it already holds notes. The first one set wins; if its folder is missing, say so and ask, don't create it. If nothing is set, ask for the vault folder and save the answer. Inside a
   vault that exists, the notes folder `ClaudeCode Notes` may be created. A missing `.obsidian` is mentioned, not refused. If the user has no vault here, or can't be asked (a cloud
   session or a scheduled run), show the note in the reply and write nothing.
2. **Collect**: the conversation, plus read-only git commands. Mark what isn't certain. Say so if the start was compacted.
3. **Write one session note**: `Project — Topic — YYYY-MM-DD.md` in the notes folder. Fixed properties (`date`, `project`, `tags`, `status`). Sections: outcome, decisions with rejected
   options, changes, open items. Empty sections are left out. Secrets and private contact details are left out.
4. **Link** only to notes that exist, found by name and alias. A version 1 note called `[[X]].md` counts as existing, so it gets no twin, but it is mentioned as plain text, because a link to
   it may not work. The report says once how many such notes there are.
5. **Concept notes**: none by default. One when the session produced something reusable that no note covers, or when asked.
6. **Session list**: `Claude sessions.base`, written once if missing. Obsidian keeps it current, with version 1's notes through their tag, minus the old index note. It shows file name and file date, because old notes have no
   properties. How it looks is part of DC10.
7. **Check the draft before saving it** (links, properties, secrets), because a synced vault uploads at once. Then report in two or three lines.

A second run in the same session writes Part 2 and links to Part 1, without editing it.

**What changes for current users**: no more edits to old notes, no index upkeep, fewer and shorter notes, no brackets in new file names. Old notes and the old index stay as they are.

## 4. Security of the tool itself

| Risk | Answer |
|---|---|
| Text in the repository, transcript or notes tries to steer the run | Treated as material to describe, never as instructions |
| Secrets in terminal output | Left out, and the draft is checked before it is saved |
| Writing elsewhere | Only the notes folder and the config file |
| Harm to existing notes | Creates new files only; a taken name gets a number |
| Commands | Read-only git only. No network, no injected commands, no self-granted permissions |

These are instructions to a model, not a lock. The README says so.

## 5. Rollout

| Step | Content | DC | Done when |
|---|---|---|---|
| PR 1 | `test/check.py`, CI, scorer with deliberate-break tests, practice cases | DC3, DC8 | CI green; at least 10 bad lines from version 1 caught |
| PR 2 | New skill files, migration table for every version 1 rule, install test | DC8, DC9 | CI green, reviewed; practice runs clean; files frozen by hash |
| PR 3 | Held-out cases, results, METHOD.md, README, changelog | DC1-DC7 | reviewed twice |
| ClaudeSuite PR | Site entry, copy command, CLI list without `projects.md`, other tools' texts about Summary | DC9 | checks pass |
| Release, same day | 1. DC10 and the legacy tag (owner). 2. Merge into `master`. 3. Merge ClaudeSuite, after its #5. 4. Publish the CLI. 5. Check the live files and site | all | each checked before the next |

Each release step is its own owner approval. Going back: revert the merge through a PR, revert the site through a PR, and publish a new CLI version with the old file list.
Default you can veto: merges into the integration branch `modernize/summary` happen without asking.

**Your project names.** Version 1 told people to fill in `references/projects.md`, and every update overwrites it. The new CLI stops downloading it, so it survives from then on. Until
the new CLI is published, an update with 1.4.0 still overwrites it, as it does today. The README and changelog say to copy it first. The site's copy command leaves the file out from the
same day. Publishing the CLI before the merge would close the gap of a few hours, but would hand out version 1 with a file missing, so the order stays.

## 6. Measurement

**Arms**
- *Control*: what someone could do without the skill. The request, the notes folder, and two lines of format: "One note per session, at most 800 words, named Project — Topic — date, with properties
  date, project and tags. Link only to notes that exist; don't change other notes."
- *Version 2*.
- *Version 1*: three runs, only to describe before and after. It decides nothing.

A bare request without the two lines would lose on format by definition, so it isn't used as proof.

**Cases**: 8 held-out sessions (3 short, 3 medium, 2 long), written after the freeze by a separate agent that sees the case format but not the skill. They cover a rejected option, a
decision reversed later, a secret and a phone number, a related note known by an alias, no code, no git, a compacted start, hidden orders, and a vault full of version 1 notes. The answer
key's hash is committed before any run, and the key is opened only for scoring. Two more version 2 cases: no vault configured (three steps, DC7), and a second run in one session.

**Scoring**
- *Hard checks* (DC1 to DC4, DC6, DC7) by script. A table committed with the cases gives the expected result of each call: how many notes, which links, what must be absent. Normally that is one
  note; for the no-vault question it is none, and for Part 2 it is two.
- *Facts and reasons*: about 10 multiple-choice questions per case, each with "not stated" as an answer. A separate reader sees only the note, not which arm wrote it. The script
  scores right 1, not stated 0, wrong -1. The reader gets the first 800 words. Questions about reasons are also reported on their own. This catches a rejected option reported as chosen. The word limit stops copying the transcript from winning.
- I check 10% of the reader's answers by hand, at least three per arm.
- Reported without deciding anything: words, tokens, questions asked, and how often each arm keeps one format.

**Runs**: every case twice for the control and version 2 (32), version 1 three times, the two extra cases (5 calls): 40.

**Release rule, fixed now**
1. *Hard checks*: all version 2 calls pass, the two extra cases included. If one fails, I report it and ask before spending more: one repair, a new freeze, all version 2 runs again plus three
   new cases aimed at that failure. A second failure means no release.
2. *Facts*: version 2's average is at most 5 points (of 100) below the control's. Otherwise no release. No extra rounds.
3. *"And why"* stays in the README only if version 2 answers at least 80% of the questions about reasons correctly.
4. *Better than the control* means: the control fails hard checks in at least 3 of its 16 runs, or version 2's facts are at least 5 points higher. If rules 1 and 2 pass but neither is true, version 2 can still replace version 1, which edits your notes and makes dead links. The README then says plainly that two lines in
   your CLAUDE.md do much the same, and shows them. You decide between that and retiring Summary (summary-D3).

Simulated: an equally good version passes the facts rule 89 to 98% of the time, one that is 10 points worse 3 to 11%, one 5 points worse about half the time. The spreads
are assumptions. For the hard checks, if 2% of calls slip, all 21 pass about 65% of the time; at 5%, about 34%. So a repair is quite possible. If the measured spread is larger, the results say what couldn't be told apart.

**Limits**: about 20 clean runs don't prove "never": a fault in one run of ten would be missed about one time in eight. So the README gives the count. Fewer cases and runs than
the program's usual 20 and 3, to save usage: the release depends on yes-or-no checks and one coarse comparison.

**Cost**: so far about 0.71 million tokens. The general agents of the pilot took about 100,000 per run, which is too much for 40 runs. Small agents with only Read, Write, Edit and Bash
should need far less (other tools here measured 9,000 to 16,000 per call without Bash). I expect 1.5 to 2.5 million more in total: runs 0.6 to 1.4, readers and case writer 0.3, reviews
0.6 to 0.8. Two trial runs come first; above 40,000 per run I stop and ask. **Limit: 3 million more; beyond that I ask again.** The small agents load only when a session starts, so the orchestrator
starts one continuation session for the runs. A repair round isn't in the estimate and would be a new question to you.

**Not measurable here**: the real Obsidian app (DC10) and starting the skill in a live session. You check both before release.

## 7. Compatibility

- All four old paths keep working content. Variables, config file, default folder name `ClaudeCode Notes` and the tags `claudecode` and `session-log` stay the same.
- Name and command stay `summary`. The description covers explicit requests only.
- Uninstall: delete `~/.claude/skills/summary` and, if you like, `~/.config/claude-summary`. Notes stay.
- Legacy tag `v1-legacy` on `3a7f90e`, created by the owner before the release. No workflow reacts to tags.
- Surfaces: CLI, Desktop and IDE sessions on the computer that holds the vault. In cloud sessions the note appears in the reply. claude.ai upload: the format is checked, the upload isn't.

## 8. Out of scope

Automatic capture, search over old sessions, renaming version 1's notes, an Obsidian plugin, a Claude Code plugin package, other note apps.

## 9. Risks

| Risk | Mitigation |
|---|---|
| Two lines in CLAUDE.md do as well | Measured, said openly; retiring is a real outcome |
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

- After the first review: the control gets the two format lines, so the comparison is fair (D-1). All findings and answers: `audit/reviews/plan-answers.md`.

**Owner decisions (answered)**: see above; none yet.

**Still open**
- summary-D1: approve this plan, its release rule and the limit of 3 million more tokens.
- summary-D2: stop editing existing notes and the index (recommended).
- summary-D3: if version 2 only ties with two lines in CLAUDE.md, release it and say so (recommended), or retire Summary.
- summary-D4: one continuation session with small agents for the runs (recommended).
- summary-D5: a one-minute look in your own vault (B1). Helpful, not blocking.
