"""Dependency-free structural verification; does not prove agent execution or Swift build."""
from pathlib import Path
import csv
import json
import re
import sys
import tomllib

ROOT = Path(__file__).resolve().parents[1]
errors = []
def require(condition, description):
    if not condition:
        errors.append(description)

def manifest(path):
    text = path.read_text()
    m = re.match(r"---\nname: ([a-z0-9-]+)\ndescription: (.+)\n", text)
    require(bool(m), f"Invalid frontmatter: {path.relative_to(ROOT)}")
    return m.group(1) if m else ""

skills = sorted((ROOT / ".agents/skills").glob("*/SKILL.md"))
require(len(skills) >= 16, "Missing canonical skills")
for p in skills:
    require(manifest(p) == p.parent.name, f"Skill name mismatch: {p}")
    mirror = ROOT / ".claude/skills" / p.parent.name / "SKILL.md"
    require(mirror.exists() and mirror.read_bytes() == p.read_bytes(), f"Mirror drift: {p.parent.name}")
require({p.parent.name for p in skills} == {p.parent.name for p in (ROOT/".claude/skills").glob("*/SKILL.md")}, "Unexpected Claude skill mirrors")

agents = sorted((ROOT / ".claude/agents").glob("*.md"))
require(len(agents) >= 12, "Missing Claude specialists")
for p in agents:
    name = manifest(p)
    require(name == p.stem, f"Agent name mismatch: {p}")
    codex = ROOT / ".codex/agents" / f"{p.stem}.toml"
    require(codex.exists(), f"Missing Codex role: {p.stem}")
    if codex.exists():
        d = tomllib.loads(codex.read_text())
        require(d.get("name") == p.stem and bool(d.get("developer_instructions")), f"Invalid Codex agent {p.stem}")
tomllib.loads((ROOT/".codex/config.toml").read_text())

settings = json.loads((ROOT/".claude/settings.json").read_text())
for key in ("PreToolUse", "PostToolUse"):
    require(bool(settings.get("hooks", {}).get(key)), f"Missing {key} hook")
    for group in settings["hooks"][key]:
        for hook in group["hooks"]:
            name = re.search(r"scripts/hooks/([a-z_]+\.py)", hook["command"])
            require(bool(name and (ROOT/"scripts/hooks"/name.group(1)).exists()), f"Missing hook script: {key}")
with (ROOT/"docs/backlog.csv").open(newline="") as f:
    rows = list(csv.DictReader(f))
expected = [f"CD-{i:03}" for i in range(1,43)]
require([r["ID"] for r in rows] == expected, "Ticket IDs/order differ")
require(sum(int(r["StoryPoints"]) for r in rows) == 142, "SP total differs from PDF")
require(sum(int(r["EstimatedHours"]) for r in rows) == 152, "Hours total differs from PDF")
seen = set()
for row in rows:
    deps = re.findall(r"CD-\d{3}", row["Dependencies"])
    require(set(deps) <= seen, f"Invalid forward/unknown dependency: {row['ID']}")
    seen.add(row["ID"])
    path = ROOT/"specs"/f"sprint-{int(row['Sprint']):02}.md"
    require(path.exists() and f"## {row['ID']} —" in path.read_text(), f"Missing ticket spec: {row['ID']}")
require(len(list((ROOT/"specs").glob("sprint-*.md"))) == 12, "Missing sprint")
for rel in ["AGENTS.md","CLAUDE.md","README.md","docs/product.md","docs/architecture.md","docs/ai-workflow.md","PROMPTS.md"]:
    require((ROOT/rel).exists(), f"Missing {rel}")
if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print(f"OK: {len(skills)} canonical skills + mirrors, {len(agents)} agent pairs, 42 tickets, 12 sprints, 142 SP / 152 h.")
