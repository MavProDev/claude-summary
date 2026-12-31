# 02 — Research

All sources fetched 2026-12-31. Obsidian's help site is blocked here, so its official source repository was used: `obsidianmd/obsidian-help` at `4708060`, folder `en/`.
Claude Code docs: `https://code.claude.com/docs/en/<page>.md`. Quotes are in `audit/evidence/sources.md`. ✔︎ marks the ones read directly by the session that wrote this plan.

## 0. Headline findings

1. **A plain request may be nearly enough.** Told where the vault is, plain Claude wrote a correct 325-word note with working links, removed a planted token, and changed no
   existing note. Version 1 wrote more, linked mostly to nothing and edited two existing notes. One run each, so a hint, not proof. It is the question the evaluation must answer.
2. **Obsidian now ships an official Claude plugin** for its file formats and command line. It doesn't write session notes. Summary shouldn't teach Obsidian syntax.
3. **Two of version 1's features are built into Obsidian**: Backlinks lists notes that link here, and Bases lists notes by their properties. They cover the backlinks and the index. Dropping the "Session Update" sections is our choice, so your notes stay yours. ✔︎
4. **`[[ ]]` in file names goes against Obsidian's documentation.** ✔︎
5. **One failing injected command cancels the whole skill.** ✔︎ Version 1 has seven.

## 1. Gap matrix

| R | Verified current practice | Change | Source |
|---|---|---|---|
| R0 | Auto memory: notes Claude keeps for itself, per project, on by default locally ✔︎. `/export`: plain text of the conversation ✔︎. `/recap`: one line ✔︎. Sessions are saved and can be resumed, by default for 30 days ✔︎. `/export <file>` can write into a vault, and `autoMemoryDirectory` can move Claude's memory there ✔︎, but one is the raw conversation and the other is notes Claude writes for itself. None writes a readable note with decisions for you | Say what each is for; build only the missing part | `memory`, `commands`, `sessions` |
| R0 | A personal skill reaches the CLI, Desktop and IDEs on that machine, not cloud or Cowork sessions. Skills enabled on claude.ai reach Cowork, cloud and signed-in terminals ✔︎ | Main path: local install. A cloud session sees a local vault only if the user connects a folder from their computer ✔︎; `CLAUDE_CODE_REMOTE` is `true` there ✔︎. So by default the skill shows the note in the reply | `skills`, `platforms` |
| R1 | "may not work as a link: `# \| ^ : %% [[ ]]`" ✔︎ | Plain names without these or the characters Windows forbids | `Linking notes and files/Internal links.md` |
| R1 | "Tags in YAML should always be formatted as a list" ✔︎; aliases too ✔︎. Obsidian writes `[[Note\|Alias]]` rather than `[[Alias]]` ✔︎ | List form; search aliases for duplicates; link to file names only | `Editing and formatting/Tags.md`, `Aliases.md` |
| R2 | Compaction keeps requests and key snippets; early details may be lost ✔︎. The transcript format "is internal to Claude Code and changes between versions" ✔︎ | Don't parse transcripts. Say in the note when the start was compacted. Drop "full" claims | `how-claude-code-works`, `sessions` |
| R2 | "A failed command aborts the entire skill invocation"; PowerShell is used on Windows without Git Bash ✔︎ | No injected commands | `skills` |
| R3 | Backlinks is a core plugin ✔︎. Bases is a core plugin with filters and tables; its table view needs Obsidian 1.9 ✔︎ | No backlink edits. One `.base` file, created once, instead of a hand-kept index | `Plugins/Backlinks.md`, `Bases/Introduction to Bases.md` |
| R4 | A vault has an `.obsidian` folder in its root by default ✔︎ | Check for it. Ask once where the vault is, remember the answer, never create one. The folder can be renamed, so a missing one is a warning, not a refusal. Obsidian's CLI can list vaults (`vaults verbose`), but only with the app running and the CLI switched on, so it isn't used | `Files and folders/Configuration folder.md` |
| R5 | Several tools put sessions into Markdown vaults (superbrain, remember, pulse, mnemo), most of them automatically. They bring hooks, databases or their own vault. Obsidian Headless (open beta) can sync a vault to a machine without the app, a possible later route for cloud sessions | Stay the small one: one command, your vault, no background process | their READMEs |
| R6 | Description at most 1,024 characters ✔︎; uploads to claude.ai accept only six keys ✔︎ | Stay inside both | `agentskills.io/specification`, `skills` |
| R7 | Reading and editing files outside the working folders can prompt for permission ✔︎ | Explain in the README; don't grant ourselves access | `permissions` |

## 2. Status of the beliefs in CLAIMS-AND-LIMITS §B

B1 open (needs the real app). B2 open but moot: the rule is documented, the Windows case wasn't run. B3 dropped (it no longer decides anything). B4 moot: the skill asks instead.

## E. Could not verify

| What | Why | What would settle it |
|---|---|---|
| Whether Obsidian follows `[[X]]` to a file named `[[X]].md` | No Obsidian here, and third-party programs aren't run | The owner clicks one link in their index note |
| Whether a bare `[[Alias]]` link opens the note, and whether Bases is switched on by default | Not stated in the docs read | Not needed: links use file names, and the README says how to switch Bases on |
| Whether a plain request is generally as good | One run | The evaluation |

## F. Owner decisions raised

Positioning: (a) build on the official Obsidian plugin: adds a dependency for little gain. **(b) Work alongside it: recommended.** Summary decides what to write and where;
Obsidian lists and links it. (c) Compete with the automatic capture tools: a different, larger product. (d) Retire: honest if the evaluation shows a plain request does as well
on everything, including repeated sessions.

## Verdict

**MODERNIZE, as a much smaller skill, with a stop rule.** The rule is in `03-PLAN.md` section 6. If version 2 fails it, nothing is released and retirement goes back to the owner.
