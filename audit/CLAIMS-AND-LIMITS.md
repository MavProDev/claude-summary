# Claims and limits

## A. Access limits (2026-12-31)

| Host | Result | Way around |
|---|---|---|
| `obsidian.md`, `help.obsidian.md` | refused by this environment's network policy | official source repo `obsidianmd/obsidian-help` |
| `mermaid.js.org` | refused | the `mermaid` package on npm, if a parser is needed |
| `code.claude.com`, `agentskills.io`, `registry.npmjs.org`, `claudesuite.xyz`, GitHub | reachable | |

No network change is needed.

## B. Claims to verify

- B1. I believe Obsidian doesn't open `[[X]].md` when a link says `[[X]]`. Open.
- B2. I believe version 1's injected commands cancel the skill on Windows without Git Bash. The rule is documented; this case wasn't run. Moot in version 2, which has none.
- B3. I believe a plain request writes notes with different names, folders and properties from session to session. Open; measured in Phase 5.
- B4. I believe Obsidian keeps a list of vaults in its global settings folder. Not used.

## C. Owner decisions

None yet. The plan's questions are in `03-PLAN.md` section 10.

## E. Still unverified

B1, B3, and anything on Windows.
