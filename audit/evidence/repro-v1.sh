#!/bin/sh
# Reproduces version 1 defects in a throwaway folder. Usage: sh audit/evidence/repro-v1.sh <folder holding v1's SKILL.md and references/>
# Needs git, curl and python3 with PyYAML. Writes nothing outside the temporary folder.
SKILL=$(cd "${1:-.}" && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; export HOME="$T/home"; mkdir -p "$HOME"
echo "1. Example frontmatter tags, parsed as YAML"
python3 - "$SKILL" <<'P'
import re,sys,yaml
for line in re.findall(r'^tags:.*', open(sys.argv[1]+'/references/formatting.md', encoding='utf-8').read(), re.M):
    print('  ', line, '->', yaml.safe_load(line))
d=yaml.safe_load(open(sys.argv[1]+'/SKILL.md', encoding='utf-8').read().split('---')[1])['description']
print('2. Description length:', len(d), 'characters')
P
echo "3. Concept names from the rules used as file names, as the pattern says"
mkdir -p "$T/notes"
for n in 'shadcn/ui' 'OAuth/JWT' 'Circuit Breakers'; do
  if (: > "$T/notes/[[$n]].md") 2>/dev/null; then echo "   ok: $n"; else echo "   cannot create: [[$n]].md"; fi
done
echo "4. A link to a note, against the file name version 1 writes"
python3 - <<'P'
import re
target=re.findall(r'\[\[([^\]|#]+)', 'see [[Circuit Breakers]]')[0]
print('   link target:', repr(target), '| file name without .md:', repr('[[Circuit Breakers]]'), '| equal:', target=='[[Circuit Breakers]]')
P
echo "5. No configuration and no vault: the documented default plus Step 1's mkdir"
N="$HOME/Documents/Obsidian Vault/ClaudeCode Notes"; mkdir -p "$N"; ls -d "$N" | sed "s|$T|<tmp>|"; [ -d "$HOME/Documents/Obsidian Vault/.obsidian" ] || echo "   not an Obsidian vault (no .obsidian folder), and nothing told the user"
echo "6. git commands from Steps 0 and 2 in a repo whose every commit is from this session"
mkdir "$T/r" && cd "$T/r" && git init -q . && git config user.name t && git config user.email t@example.invalid
echo a > a; git add a; git commit -qm one; echo b > b; git add b; git commit -qm two; echo c > c; git add c
echo "   git diff --stat with a staged new file prints: '$(git diff --stat)'"
git diff --stat HEAD~2 >/dev/null 2>&1 || echo "   git diff --stat HEAD~2 (N = 2 commits) fails: no such revision"
echo "7. README manual install URL"
echo "   HTTP $(curl -s -o /dev/null -w '%{http_code}' https://raw.githubusercontent.com/ExampleOrgDev/claude-summary/main/SKILL.md)"
echo "8. File-time fallback in a folder without git"
mkdir -p "$T/p/node_modules/x" "$T/p/src"; for i in $(seq 40); do : > "$T/p/node_modules/x/$i.js"; done; : > "$T/p/src/real.py"
cd "$T/p"; echo "   first 30 results: $(find . -maxdepth 3 -mmin -360 -type f | head -30 | grep -c node_modules) from node_modules"
