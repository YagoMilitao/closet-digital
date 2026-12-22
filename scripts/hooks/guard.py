"""Conservative Claude PreToolUse guard. Not a security sandbox."""
import json
import re
import sys
from pathlib import Path, PurePath

DESTRUCTIVE = (
    r"\bgit\s+(?:reset\s+--hard|clean\s+-[^\s]*f|push\s+[^\n]*(?:--force\b|-f\b))",
    r"\brm\s+[^\n;&|]*-[^\s]*r[^\s]*f\b",
    r"\brm\s+[^\n;&|]*-[^\s]*f[^\s]*r\b",
)
PRIVATE_DIRS = {"private", "personal-media", "receipts", "backups"}
PRIVATE_SUFFIXES = {".p12", ".p8", ".mobileprovision", ".sqlite", ".store"}

def reason(event):
    tool = event.get("tool_name")
    data = event.get("tool_input", {})
    if not isinstance(data, dict):
        return "Malformed tool input."
    if tool == "Bash":
        cmd = data.get("command", "")
        if not isinstance(cmd, str):
            return "Malformed shell command."
        if any(re.search(pattern, cmd) for pattern in DESTRUCTIVE):
            return "Destructive command blocked; use a reversible alternative and consult the owner."
    if tool in {"Edit", "Write", "MultiEdit"}:
        path = data.get("file_path", "")
        if not isinstance(path, str) or not path:
            return "Missing file path."
        p = PurePath(path)
        try:
            relative = Path(path).resolve().relative_to(Path(__file__).resolve().parents[2])
            private = bool(relative.parts and relative.parts[0].lower() in PRIVATE_DIRS)
        except ValueError:
            private = False
        if (private
            or p.suffix.lower() in PRIVATE_SUFFIXES
            or (p.name.startswith(".env") and p.name != ".env.example")):
            return "Sensitive storage/config path blocked; do not place private data or secrets in agent edits."
    return None

def main():
    try:
        event = json.load(sys.stdin)
        if not isinstance(event, dict):
            raise ValueError("expected object")
        # A malformed envelope should not silently bypass the guard.
        if not isinstance(event.get("tool_name"), str):
            raise ValueError("missing tool_name")
        denial = reason(event)
    except (ValueError, TypeError):
        denial = "Invalid hook event; check hook configuration."
    if denial:
        print(denial, file=sys.stderr)
        return 2
    return 0

if __name__ == "__main__":
    sys.exit(main())
