"""Advisory harness check only after edits to harness configuration."""
import json
import subprocess
import sys
from pathlib import Path

def main():
    try:
        data = json.load(sys.stdin).get("tool_input", {})
        path = Path(data.get("file_path", ""))
    except (ValueError, TypeError, AttributeError):
        return 0
    root = Path(__file__).resolve().parents[2]
    try:
        relative = path.resolve().relative_to(root)
    except ValueError:
        return 0
    if relative.parts and (relative.parts[0] in {".claude", ".agents", ".codex", "scripts", "specs"} or relative.name == "AGENTS.md"):
        result = subprocess.run([sys.executable, str(root / "scripts/validate_harness.py")], cwd=root, capture_output=True, text=True)
        if result.returncode:
            print("Harness advisory: fix configuration before handoff.\n" + result.stdout + result.stderr, file=sys.stderr)
    return 0

if __name__ == "__main__":
    sys.exit(main())
