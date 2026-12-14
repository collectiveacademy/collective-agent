#!/bin/sh
# check-marketplace.sh: the naming and dependency rules that collective routes by.
# Run from the repo root. POSIX sh plus python3 for JSON. Exit 1 and print each break.
#   - every plugins/* folder has a marketplace entry, and every entry a folder;
#   - no plugin.json carries "version" (unpinned: every commit ships);
#   - each director plugin collective-<key>: dependencies exactly ["collective"], in plugin.json and in its entry;
#     skill skills/<key>/SKILL.md exists (an agent agents/<key>.md is optional, checked if present); each
#     description starts "Director for collective. Loaded by collective."; the skill's first body line loads collective;
#     <key> is in the directors catalog of core policy.json;
#   - every catalog key has a plugin;
#   - every skill description is at most 600 chars (the hub `collective`: 1100);
#   - every agent has a `model:` line;
#   - every plugin has at least one eval case (evals/<case>/prompt.md or case.yaml);
#   - every backticked tool-looking name (mcp__..., notion-..., slack_...) in a SKILL.md or agent is
#     listed in tools/known-tools.txt;
#   - every name "collective:<x>" or "collective-<key>:<y>" in a plugin file points to an existing skill or agent.
cd "$(dirname "$0")/.." || exit 2
exec python3 -I - <<'PY'
import json, os, re, sys, glob
bad = []
m = json.load(open(".claude-plugin/marketplace.json"))
entries = {p["name"]: p for p in m["plugins"]}
folders = sorted(os.path.basename(d) for d in glob.glob("plugins/*") if os.path.isdir(os.path.join(d, ".claude-plugin")))
for f in folders:
    if f not in entries: bad.append(f"no marketplace entry: {f}")
for n, e in entries.items():
    if e["source"] != f"./plugins/{n}": bad.append(f"entry source: {n}")
    if n not in folders: bad.append(f"entry without folder: {n}")
policy = json.load(open("plugins/collective/skills/collective/policy.json"))
catalog = policy.get("directors", {})
desc_start = "Director for collective. Loaded by collective."
gate = "If the `collective` skill is not loaded in this conversation, load it first"
def front_raw(path):
    return open(path).read().split("---\n", 2)[1]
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
        if not os.path.exists(path):
            if kind == "skill": bad.append(f"missing {kind}: {path}")
            continue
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
for path in glob.glob("plugins/*/skills/*/SKILL.md"):
    d, _ = front(path)
    limit = 1100 if path == "plugins/collective/skills/collective/SKILL.md" else 600
    if len(d) > limit: bad.append(f"description {len(d)} chars, limit {limit}: {path}")
for path in glob.glob("plugins/*/agents/*.md"):
    if not re.search(r"^model:\s*\S", front_raw(path), re.M): bad.append(f"agent without model: {path}")
for f in folders:
    cases = [c for c in glob.glob(f"plugins/{f}/evals/*/") if os.path.basename(c.rstrip("/")) not in ("mocks", "results")
             and (os.path.exists(c + "prompt.md") or os.path.exists(c + "case.yaml"))]
    if not cases: bad.append(f"no eval case: plugins/{f}/evals/")
known = set(l.split("#")[0].strip() for l in open("tools/known-tools.txt")) - {""}
tool = re.compile(r"`((?:mcp__[\w-]+|notion-[a-z][a-z-]*|slack_[a-z][a-z_]*))`")
for path in glob.glob("plugins/*/skills/*/SKILL.md") + glob.glob("plugins/*/agents/*.md"):
    for n in sorted(set(tool.findall(open(path).read()))):
        if n not in known: bad.append(f"tool name not in tools/known-tools.txt: {n} in {path}")
# Release tag: every plugin.json and marketplace entry description ends with the same "(vYYYY.MM.DD[.n])".
ver = re.compile(r"\((v\d{4}\.\d{2}\.\d{2}(?:\.\d+)?)\)$")
tags = {n: (ver.search(e["description"]) or [None, None])[1] for n, e in entries.items()}
for f in folders:
    d = json.load(open(f"plugins/{f}/.claude-plugin/plugin.json")).get("description", "")
    tags[f"{f}/plugin.json"] = (ver.search(d) or [None, None])[1]
if None in tags.values() or len(set(tags.values())) != 1: bad.append(f"release tags differ or missing: {tags}")
for b in bad: print(b)
print("ok" if not bad else f"{len(bad)} problem(s)")
sys.exit(1 if bad else 0)
PY
