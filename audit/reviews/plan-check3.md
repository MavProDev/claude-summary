# Independent plan check: answers

The orchestrator ran two reviewers, each followed by an adversarial verifier, on 2026-12-31. Result: no blockers. Items as sent; the full text wasn't requested.

| Item | Answer | Reason or change |
|---|---|---|
| F-1 link targets are file names | accepted | Matches Obsidian's `Aliases.md`; the scorer checks file names only |
| F-2, D-9 cloud logic | accepted | Checked `CLAUDE_CODE_REMOTE` and "Use a folder on your computer" in the docs. Added: a connected folder with the vault may be used if the user names it |
| F-3 Bases needs 1.9 | accepted | `Bases/Views.md` lists the table view from 1.9 |
| F-4 description isn't a lock | accepted | Section 7 |
| D-1 what "no release" means | accepted | A small replacement skill; each step is its own approval |
| D-2 two tiers | changed | Safety and format as proposed. Link targets, note count, DC6 and DC7 weren't placed in a tier; they count with safety, because the README promises them |
| D-3 20 questions | accepted | New simulation: 91% for an equal version, 85% with 10 questions |
| D-4 the control's checks | accepted | Vault root added; failures must come from at least 2 cases; the README shows the tested text |
| D-5 "better" | accepted | Needs +5 and 6 of 8 cases |
| D-6 budget | accepted | Version 1 dropped, one combined review plus the release pass, limit 2 million |
| D-7 try an agent here first | done, failed | "Agent type not found" twice, so the continuation session is needed |
| D-8 run protocol | accepted | Section 6 |
| D-10 release step 0 | accepted | Section 5 |
| D-11 tool lock | not used | Breaks upload and ends after a question |
| D-12 version 1's default folder | accepted | Ask once if `.obsidian` is missing |

A correction to the notes on this check: 17 of 19 links led nowhere by exact file name. 15 of 19 still do when the brackets in version 1's file names are ignored. The audit uses 15.
