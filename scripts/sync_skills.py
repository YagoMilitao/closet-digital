"""Synchronize Claude skill mirrors from the canonical project skills."""
from pathlib import Path
import shutil

root = Path(__file__).resolve().parents[1]
for src in sorted((root / ".agents/skills").glob("*/SKILL.md")):
    dest = root / ".claude/skills" / src.parent.name / "SKILL.md"
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dest)
    print(src.parent.name)
