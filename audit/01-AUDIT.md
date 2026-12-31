# 01 — Audit of Summary version 1

Audited commit: `3a7f90e` (`master`, 2026-04-20). All `file:line` references are at that commit. Files: `SKILL.md` (S), `references/concept-rules.md` (C),
`references/formatting.md` (F), `references/projects.md` (P), `README.md` (R). Every file was read in full. Reproduction: `sh audit/evidence/repro-v1.sh <v1 folder>`,
output in `repro-v1.out`. One pilot run per arm: `audit/evidence/pilot/`.

## 1. Verdict

- Notes are saved as `[[Name]].md` (S:143, S:171). Obsidian's own docs list `[[ ]]` among characters that may not work in a link, so the notes this skill exists to connect may not connect.
- It edits the user's existing notes by default, up to five per run plus extra sections (S:134, S:180-186). The skill never asks; only Claude Code's own permission prompt stands in between, if it is on.
- It pushes for quantity: 20 or more links and at least one concept note per session. In the pilot, 15 of the 19 links in the session note matched no note, even after ignoring the brackets in file names.
- With nothing configured it creates a folder that isn't a vault and reports success (S:56, S:83).
- It loads about 42,000 characters of instructions, much of it one long example about another project.
- **Bottom line: rewrite it, much smaller.** The idea is good, and most of the machinery works against it.

## 2. Mechanics, as written

| Step | What happens | Lines |
|---|---|---|
| 0 | Seven shell commands are pasted into the prompt: folder, date, branch, log, diff, status, first 50 lines of CLAUDE.md | S:24-42 |
| 1 | Find the notes folder (variables, config file, fixed default), create it if missing, name the project, model and duration | S:46-90 |
| 2 | Git statistics for the session, or files changed in the last 6 hours | S:92-102 |
| 3 | Pull ten kinds of information from the conversation | S:104-124 |
| 4 | List concept candidates, search the vault by file name | S:126-138 |
| 5 | Write a session log with ten sections | S:140-166 |
| 6 | Write concept notes; eight or more go to subagents | S:168-176 |
| 7 | Edit up to five existing notes; edit the index note | S:178-193 |
| 8 | Print counts | S:195-215 |

## 3. Component scorecard

| Part | Lines | Call | Why |
|---|---|---|---|
| Description | S:3-17 | Rewrite | Too long for the spec, fires on "appears to be wrapping up" |
| Pasted-in commands | S:22-42 | Cut | One failing command stops the whole skill; CLAUDE.md is already loaded |
| Paths | S:46-66 | Fix | Keep variables and config; drop the guessed default |
| Project detection | S:84-88, P | Simplify | Folder or remote name is enough; users' own table must survive upgrades |
| Session review | S:104-124 | Simplify | Good list, overlapping items |
| Concept notes | S:126-138, C | Simplify | Keep "search first" and the usefulness test; drop the minimum |
| Session log format | S:140-166, F:1-128 | Rewrite | Fixed ten sections and link targets cause filler |
| Editing old notes, index | S:178-193, C:76-98, F:132-159 | Cut | Obsidian shows backlinks itself; a Base can list sessions |
| Edge cases | S:219-264 | Simplify | Keep Part 2, short and no-git cases |
| NEVER rules | S:268-284 | Simplify | Fifteen rules, two contradict the edge cases |
| Examples | F:163-446 | Rewrite | One breaks the format it teaches; private-looking project names |

## 4. Findings

"Confirmed" means reproduced or shown directly by the text. Sources for "docs" are in `02-RESEARCH.md`.

| ID | Where | What is wrong | Why it matters | Status |
|---|---|---|---|---|
| C1 | S:64, S:143, S:171, F:5, F:110 | File names contain `[[` and `]]`; S:64 claims this works in Obsidian | A link `[[X]]` asks for a note called `X`, and the file is called `[[X]]`. Links to sessions, concepts and the index may all miss | Mismatch confirmed; the docs warn against it. Behaviour in the real app: B1 |
| C2 | S:134, S:180-186, C:76-98 | Existing notes are edited by default, with no preview. C:97 limits this to the notes folder "or paths confirmed writable", which S:134 doesn't repeat | The user's own writing changes without the skill asking. The pilot changed two of three existing notes, one outside the notes folder | Confirmed |
| H1 | S:56, S:83 | No configuration: creates `~/Documents/Obsidian Vault/ClaudeCode Notes` | Notes land outside the real vault, and the report says all is well | Confirmed by reading; repro 5 only shows what that folder looks like |
| H2 | S:117, S:123, S:166 | Copies raw errors, logs and terminal output; nothing says to remove secrets | Vaults are often synced. The pilot run removed the token anyway, but nothing requires it | Confirmed by reading |
| H3 | F:321, F:386 | Example properties read `tags: #pattern …`. YAML treats `#` as a comment, so there are no tags | Notes copied from the example have empty properties | Confirmed (repro 1) |
| H4 | R:16 | Manual install address points to a placeholder organization; answers 404 | Manual install can't work. It would also fetch one file of four | Confirmed (repro 7) |
| H5 | S:160-161, S:275, F:92 | 20 or more links per log, "every named entity" | Fills the graph with names that lead nowhere | Pilot: 15 of 19, brackets ignored |
| H6 | S:24-42 | Injected commands with no declared shell or permissions | Docs: a failing one cancels the skill. With no shell declared, Windows without Git Bash runs them in PowerShell, where `2>/dev/null \|\| echo` and `head` aren't valid | Rule confirmed in docs; not run on Windows |
| H7 | S:14-16 | Runs when the user "appears to be wrapping up" and mentions documentation or notes; "ALWAYS execute immediately" | Mentioning notes is enough to start writing to a personal vault | Confirmed by reading |
| H8 | P:3, P:19 | Tells users to edit a file that the installer overwrites | An update deletes their project table | Confirmed in ClaudeSuite `cli/index.js` |
| H9 | R:3, S:252, site | "Snapshots everything", "full fidelity", "scans the full conversation" | After compaction the skill sees a summary, as S:108 itself says | False as written |
| H10 | R:7-31, site | Neither the README nor the site says that the vault has to be configured | Leads new users straight into H1 | Confirmed |
| M1 | S:3-17 | Description is 1,042 characters; the spec allows 1,024 | Breaks the spec that claude.ai uploads follow | Confirmed (repro 2) |
| M2 | S:98-99 | `HEAD~N` fails when all commits belong to the session | First sessions lose their statistics | Confirmed (repro 6) |
| M3 | S:33 | `git diff --stat` leaves out staged files; `git status --short` (S:37) does list them | Their line counts are missed | Confirmed (repro 6) |
| M4 | S:100 | Without git, the file search includes `node_modules` | In a folder built to show it, 29 of 30 results were packages | Confirmed (repro 8) |
| M5 | C:14, F:221 | Suggested names contain `/` | Shell writes fail; the Write tool makes a stray folder instead | Confirmed (repro 3) |
| M6 | S:226 against S:147; S:227 against S:272 | "Skip what doesn't apply" against "ALL 10 required"; "only if something new" against "NEVER skip" | Behaviour depends on which rule wins | Confirmed |
| M7 | S:131-132 | Duplicates are searched by file name only, not aliases | A note known by another name gets a twin | Confirmed |
| M8 | S:52, S:131 | Setting only the notes folder leaves the vault root undefined | The search has nowhere to look | Confirmed |
| M9 | S:188-192 | Totals and tables in the index are kept by hand | Drift, and conflicts with sync | Confirmed by reading |
| M10 | F:35, F:175, S:89 | The example names a model version; the skill records the model from "self-knowledge" | Gets copied, and ages | Confirmed |
| M11 | S:90 | Without commits, duration is guessed from the depth of the conversation | A made-up number in a record that says "exact numbers" | Confirmed |
| L1 | F:167-312 | The session example lacks "Key Decisions" and `#session-log` | It teaches the wrong format | Confirmed |
| L2 | F:326, F:310, F:86, C:35, S:135 | Personal-looking names and tags in shipped examples | Privacy hygiene | Confirmed |
| L3 | R:35-45 | Says 10 sections, lists 9 | Small, visible | Confirmed |
| L4 | R:57 | Says the index is at the vault root; S:188 puts it in the notes folder | Users look in the wrong place | Confirmed |
| L5 | F:432-434, F:240-247 | Market and standards figures without a source | Unsourced facts in shipped text | Confirmed |
| L6 | repo | No tests, CI, changelog or version | Nothing would notice a break | Confirmed |

Prompt injection: CLAUDE.md is pasted in raw (S:39-42) and existing notes are read before editing (S:134). Neither is marked as data. With C2 this gives text in a
repository or note a path into the user's vault. Medium, by reading.

## 5. Claims inventory

| Claim | Where | Tag |
|---|---|---|
| Ten sections per log | R:35, site | True for the skill's text, not for its example |
| "20+ wikilinks per note" | site | An instruction, not a benefit (H5) |
| "Snapshots everything" (R:3), "full fidelity" (S:252, site), "Scans the full conversation", "snapshots the whole session" (site) | as given | False after compaction |
| "Keeping the graph navigable in both directions" (R:53), "Bidirectional backlink injection" (site) | as given | Unnecessary: Obsidian's Backlinks view does this |
| "Every Claude Code session you run disappears the moment you close the window" | site | False: sessions are saved locally and can be resumed, by default for 30 days (docs) |
| "Detects everything automatically" | R:31 | False: the vault must be configured (H1) |
| "Automatic project detection across any codebase" | site | Needs evidence |
| Bracketed names "work in Obsidian" | S:64 | Contradicted by the docs |
| "The `npx` installer handles these automatically" | R:20 | Verified by code (CLI 1.4.0) |
| Figures in the examples | F:171-434 | Unsourced; removed with the examples |

## 6. Worth keeping

- One command that turns a session into a note you own, in plain Markdown.
- Decisions with their reasons and the rejected options. This is what people look up later.
- Search before creating; never overwrite.
- Part 1 and Part 2 for long sessions.
- Following the project's CLAUDE.md when suggesting next steps (S:284).
- The variables and config file for the vault location.

## 7. Where each thing can be proven

| Behaviour | Where |
|---|---|
| File names, properties, links, untouched notes, leaked secrets | This container, by script |
| Quality of what is remembered | Fresh subagents on made-up sessions, scored by script against planted facts |
| Install on Windows and Linux | GitHub Actions, `windows-latest` and `ubuntu-latest` |
| Links and the session list in the real Obsidian app | The owner, by hand (about 3 minutes) |
| Loading the skill and running it in a real session | The owner, by hand |
| Upload to claude.ai | Format by script; the upload itself by the owner |

Only the owner can: create the legacy tag, click the merges if needed, look at notes in Obsidian.

## 8. Research agenda

| R | Question | Feeds |
|---|---|---|
| R0 | Does Claude Code, Obsidian or a plain request already do this? Which surfaces reach a vault? | the verdict |
| R1 | Links, file names, tags, properties, aliases | C1, H3, M5, M7 |
| R2 | What a skill sees after compaction; injected commands | H6, H9 |
| R3 | Backlinks and Bases instead of edits and an index | C2, M9 |
| R4 | Finding the vault | H1, M8 |
| R5 | Comparable tools | positioning |
| R6 | Skill format limits | M1 |
| R7 | Safe writing, secrets | C2, H2 |
