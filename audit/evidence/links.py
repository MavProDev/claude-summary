"""Count wikilinks in notes a run created or changed, and how many point at no note or alias. Usage: links.py VAULT"""
import pathlib, re, sys
vault = pathlib.Path(sys.argv[1]); notes = list(vault.rglob("*.md")); names = set()
for n in notes:
    names.add(n.stem.lower())
    m = re.match(r"---\n(.*?)\n---", n.read_text(encoding="utf-8"), re.S)
    if m and "aliases:" in m[1]:
        names |= {a.strip().lower() for a in re.findall(r"^\s+- (.+)$", m[1].split("aliases:")[1].split("tags:")[0], re.M)}
for n in notes:
    text = re.sub(r"```.*?```|`[^`\n]*`", "", n.read_text(encoding="utf-8"), flags=re.S)
    links = {l.split("/")[-1].strip().lower() for l in re.findall(r"\[\[([^\]|#]+)", text)}
    if links: print(f"{n.name}: {len(links)} different links, {len(links - names)} point at nothing; {len(text.split())} words")
