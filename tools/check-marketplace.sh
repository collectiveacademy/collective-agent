#!/bin/sh
# check-marketplace.sh: the naming and dependency rules that collective routes by.
# Run from the repo root. POSIX sh plus python3 for JSON. Exit 1 and print each break.
#   - every plugins/* folder has a marketplace entry, and every entry a folder;
#   - no plugin.json carries "version" (unpinned: every commit ships);
#   - each director plugin collective-<key>: dependencies exactly ["collective"], in plugin.json and in its entry;
#     agent agents/<key>.md and skill skills/<key>/SKILL.md exist; both descriptions start
#     "Director for collective. Loaded by collective."; the skill's first body line loads collective;
#     <key> is in the directors catalog of core policy.json;
#   - every catalog key has a plugin;
#   - every name "collective:<x>" or "collective-<key>:<y>" in a plugin file points to an existing skill or agent.
cd "$(dirname "$0")/.." || exit 2
exec python3 -I - <<'PY'
import json, os, re, sys, glob
bad = []
m = json.load(open(".claude-plugin/marketplace.json"))
entries = {p["name"]: p for p in m["plugins"]}
folders = sorted(os.path.basename(d) for d in glob.glob("plugins/*") if os.path.isdir(d))
for f in folders:
    if f not in entries: bad.append(f"no marketplace entry: {f}")
for n, e in entries.items():
    if e["source"] != f"./plugins/{n}": bad.append(f"entry source: {n}")
    if n not in folders: bad.append(f"entry without folder: {n}")
policy = json.load(open("plugins/collective/skills/collective/policy.json"))
catalog = policy.get("directors", {})
desc_start = "Director for collective. Loaded by collective."
gate = "If the `collective` skill is not loaded in this conversation, load it first"
def front(path):
    t = open(path).read(); parts = t.split("---\n", 2)
    d = re.search(r"^description: (.*)$", parts[1], re.M)
    return (d.group(1) if d else ""), parts[2].lstrip("\n")
names = set()
for f in folders:
    pj = json.load(open(f"plugins/{f}/.claude-plugin/plugin.json"))
    if pj.get("name") != f: bad.append(f"plugin.json name != folder: {f}")
    if "version" in pj or "version" in entries.get(f, {}): bad.append(f"version pinned: {f}")
    for a in glob.glob(f"plugins/{f}/agents/*.md"): names.add(f"{f}:{os.path.basename(a)[:-3]}")
    for s in glob.glob(f"plugins/{f}/skills/*/SKILL.md"): names.add(f"{f}:{s.split('/')[-2]}")
    if f == "collective":
        if pj.get("dependencies") or entries.get(f, {}).get("dependencies"): bad.append("core must not depend on anything")
        continue
    if not f.startswith("collective-"): bad.append(f"plugin name not collective-<key>: {f}"); continue
    key = f[len("collective-"):]
    if pj.get("dependencies") != ["collective"]: bad.append(f"plugin.json dependencies != [\"collective\"]: {f}")
    if entries.get(f, {}).get("dependencies") != ["collective"]: bad.append(f"entry dependencies != [\"collective\"]: {f}")
    if key not in catalog: bad.append(f"not in policy.json directors: {key}")
    for kind, path in (("agent", f"plugins/{f}/agents/{key}.md"), ("skill", f"plugins/{f}/skills/{key}/SKILL.md")):
        if not os.path.exists(path): bad.append(f"missing {kind}: {path}"); continue
        d, body = front(path)
        if not d.startswith(desc_start): bad.append(f"{kind} description must start '{desc_start}': {path}")
        if kind == "skill" and not body.startswith(gate): bad.append(f"skill first line must load collective: {path}")
for key in catalog:
    if f"collective-{key}" not in folders: bad.append(f"catalog key without plugin: {key}")
ref = re.compile(r"\bcollective(?:-[a-z-]+)?:[a-z][a-z-]*\b")
for path in glob.glob("plugins/*/**/*.md", recursive=True) + glob.glob("plugins/*/**/*.json", recursive=True):
    if "/evals/results/" in path: continue
    for r in set(ref.findall(open(path).read())):
        if r.startswith("collective-<"): continue
        if r not in names: bad.append(f"unknown name {r} in {path}")
for b in bad: print(b)
print("ok" if not bad else f"{len(bad)} problem(s)")
sys.exit(1 if bad else 0)
PY
