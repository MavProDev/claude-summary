# Quotes behind 02-RESEARCH.md

Fetched 2026-12-31. Lines are copied as served; long lines are cut at 420 characters.

**obsidianmd/obsidian-help@4708060 en/Linking notes and files/Internal links.md**

> A string which contains the following characters may not work as a link: `# | ^ : %% [[ ]]`.

**obsidianmd/obsidian-help@4708060 en/Editing and formatting/Tags.md**

> You can also add tags using the `tags` [[Properties|property]]. Tags in YAML should always be formatted as a list:

**obsidianmd/obsidian-help@4708060 en/Linking notes and files/Aliases.md**

> To add an alias for a note, add `aliases` property in the note [[Properties]]. Aliases should always be formatted as a list in YAML.

**obsidianmd/obsidian-help@4708060 en/Plugins/Backlinks.md**

> description: With the Backlinks plugin, you can see all the backlinks for the active note.

**obsidianmd/obsidian-help@4708060 en/Bases/Introduction to Bases.md**

> Bases is a [[Core plugins|core plugin]] that lets you create database-like views of your notes. Using a base you can view, edit, sort, and filter files and their [[Properties|properties]]. Bases can help you organize everything from projects to travel plans, reading lists, and more.

**obsidianmd/obsidian-help@4708060 en/Files and folders/Configuration folder.md**

> By default, your configuration folder is named `.obsidian` and placed in the vault folder. When using a syncing service, or if you wish to test different profiles in the same vault, you may want to change your config folder.

**https://code.claude.com/docs/en/skills.md**

> A failed command aborts the entire skill invocation, not just its own placeholder. Claude never sees the skill content for that invocation. The abort shows `Shell command failed for pattern "..."`. The error message includes the command's output.

**https://code.claude.com/docs/en/skills.md**

> * `shell: bash` when bash isn't available: the invocation fails before any command runs. This happens on Windows without Git Bash. Claude Code shows ``Skill <name> requires bash (`shell: bash` in frontmatter) but Git Bash was not found``.

**https://code.claude.com/docs/en/skills.md**

> [Cowork](https://claude.com/product/cowork) sessions and [cloud sessions](https://code.claude.com/docs/en/cloud-environments.md#what-carries-over-from-your-setup), including [cloud scheduled tasks](https://code.claude.com/docs/en/routines.md), don't read `~/.claude/skills/` on your machine. Both interactive and scheduled Cowork sessions load the skills enabled for your claude.ai account, synced at session start. Mana

**https://code.claude.com/docs/en/skills.md**

> | claude.ai skill uploads, the Skills API, and packaging with `package_skill.py` from [anthropics/skills](https://github.com/anthropics/skills) | `name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools` |

**https://code.claude.com/docs/en/sessions.md**

> Each line is a JSON object: a message, a tool use or result, a record of a request Claude Code sent the model, or a metadata entry. The entry format is internal to Claude Code and changes between versions, so scripts that parse these files directly can break on any release. To build on session data, use `/export` or the [script interfaces](#access-conversations-from-scripts) instead.

**https://code.claude.com/docs/en/sessions.md**

> Sessions are saved continuously to [local transcript files](#export-and-locate-session-data) as you work, so you can return to one after exiting or running `/clear`. Use these entry points:

**https://code.claude.com/docs/en/how-claude-code-works.md**

> Claude Code manages context automatically as you approach the [auto-compact window](https://code.claude.com/docs/en/model-config.md#context-window-and-auto-compaction). It compacts the conversation into a summary. The summary keeps your requests and key code snippets, but detailed instructions from early in the conversation may be lost. Put persistent rules in CLAUDE.md.

**https://code.claude.com/docs/en/commands.md**

> | `/export [filename]` | Export the current conversation as plain text. With a filename, writes directly to that file, and on v2.1.327 or later refuses one that already exists. Without, opens a dialog to copy to clipboard or save to a file |

**https://code.claude.com/docs/en/commands.md**

> | `/recap` | Generate a one-line summary of the current session on demand. See [Session recap](https://code.claude.com/docs/en/interactive-mode.md#session-recap) for the automatic recap that appears after you've been away |

**https://code.claude.com/docs/en/memory.md**

> Auto memory is on by default in local sessions. Outside [Claude Tag](https://claude.com/docs/claude-tag/overview) sessions, a session in a [self-hosted environment](https://code.claude.com/docs/en/self-hosted-environments-configuration.md#how-each-session’s-config-is-assembled) runs with auto memory off by default.

**https://code.claude.com/docs/en/memory.md**

> Auto memory lets Claude accumulate knowledge across sessions without you writing anything. As it works, Claude saves four kinds of notes for itself. Claude records the kind as a `type` field in the memory file's frontmatter:

**https://code.claude.com/docs/en/permissions.md**

> * **Paths outside your working directories**: most of these commands prompt.

**https://agentskills.io/specification.md**

> | `description` | Yes | Max 1024 characters. Non-empty. Describes what the skill does and when to use it. |

**https://code.claude.com/docs/en/skills.md**

> * Any other combination: the commands run through the Bash tool when bash is available. When it isn't, they run through the PowerShell tool.

**https://code.claude.com/docs/en/memory.md**

> To store auto memory in a different location, set `autoMemoryDirectory` in your `settings.json`. It is read from any [settings scope](https://code.claude.com/docs/en/settings.md#settings-precedence): user, project, local, policy, or `--settings`.

**Comparable tools** (README, default branch): m3talux/superbrain, remember-md/remember, muhammademanaftab/pulse, jojoprison/mnemo.
**Official plugin**: obsidianmd/obsidian-skills at `43d0e1f`: seven skills, none about sessions.
