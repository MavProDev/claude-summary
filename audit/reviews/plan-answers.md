# Answers to the plan reviews

Re-checked by the author against the files; no separate agent per finding (see the plan's decisions log).

| Finding | Answer |
|---|---|
| T-1 to T-3, T-8, T-9, T-14 to T-19 | Fixed in `01-AUDIT.md` |
| T-4 to T-6, T-10, T-12, T-13, T-20 | Fixed in `02-RESEARCH.md` |
| T-7 | Prompts recorded in `audit/evidence/pilot/README.md` |
| T-11 | Quote for the "no shell declared" case added to `sources.md` |
| D-1 | Fixed: the control gets the format; format isn't used as proof |
| D-2 | Fixed: the CLI is pointed at the release candidate |
| D-3, D-20 | Release order, warning and "table only" added. One more overwrite with CLI 1.4.0 can't be prevented from this repository |
| D-4, D-5, D-21 | New release rule, simulated; the consistency rule is gone |
| D-6 | The README gives the number of runs |
| D-7 to D-10 | One note required, related link required, questions with a blind reader, word limit, separate case writer, committed key hash |
| D-11, D-12, D-15 | DC1, DC4, DC6, DC7 and the case list cover them |
| D-13 | The small agents get Bash |
| D-14 | Version 1's default folder is used if it holds notes; a missing `.obsidian` only warns |
| D-16, D-19 | Release step added; practice and held-out cases separated |
| D-17 | The note is shown in the reply; no file |
| D-18 | The draft is checked before saving |
| D-22 | Marked as not deciding; version 1 cut to three runs |
| D-23 | New budget with a stop after two trial runs |

## Second pass

| Finding | Answer |
|---|---|
| P-1, P-2 | Fixed: DC6 and DC7 count, with a table of expected results per call |
| P-3 | Partly. The site's copy command leaves the file out. The order stays: the CLI first would install version 1 with a file missing. The gap is hours, and the same overwrite happens on every update today |
| P-4 | Fixed: counts as existing, mentioned without a link, reported once |
| P-5 | Fixed: order, missing folders and when to ask are spelled out |
| P-6 | Fixed in the plan; the display is checked in DC10 |
| P-7 to P-9 | Fixed: a floor for reasons, the same word limit for the control, a definition of "better" |
| P-10 | Odds stated; a repair round needs a new approval |
| P-11, P-12 | Fixed |

This also completes the answers to D-3, D-9, D-11, D-12, D-14 and D-15. T-13 stays partly open: the comparable tools are described from their READMEs without quotes, and no decision rests on them.
