import importlib.util
import json
import subprocess
import sys
import unittest
from pathlib import Path

path = Path(__file__).resolve().parents[1] / "hooks" / "guard.py"
spec = importlib.util.spec_from_file_location("guard", path)
guard = importlib.util.module_from_spec(spec)
spec.loader.exec_module(guard)

class GuardTests(unittest.TestCase):
    def test_read_only_shell(self):
        self.assertIsNone(guard.reason({"tool_name":"Bash","tool_input":{"command":"git status --short"}}))
    def test_destructive_shell(self):
        for command in ["git reset --hard HEAD", "git clean -fd", "git push origin main --force", "rm -rf private"]:
            with self.subTest(command=command):
                self.assertIsNotNone(guard.reason({"tool_name":"Bash","tool_input":{"command":command}}))
    def test_sensitive_edit(self):
        for file in [str(path.parents[2] / ".env"), str(path.parents[2] / "private/photo.jpg"), "/repo/cert.p12", str(path.parents[2] / "backups/archive.zip")]:
            self.assertIsNotNone(guard.reason({"tool_name":"Write","tool_input":{"file_path":file}}))
    def test_allowed_edit(self):
        self.assertIsNone(guard.reason({"tool_name":"Write","tool_input":{"file_path":"/repo/ClosetDigital/Domain/Garment.swift"}}))
    def test_receipt_feature_source_allowed(self):
        file = path.parents[2] / "ClosetDigital/Features/Receipts/ReceiptView.swift"
        self.assertIsNone(guard.reason({"tool_name":"Write","tool_input":{"file_path":str(file)}}))
    def test_invalid_json_blocked(self):
        result = subprocess.run([sys.executable, str(path)], input="invalid", text=True, capture_output=True)
        self.assertEqual(result.returncode, 2)
    def test_missing_tool_name_blocked(self):
        result = subprocess.run([sys.executable, str(path)], input=json.dumps({}), text=True, capture_output=True)
        self.assertEqual(result.returncode, 2)

if __name__ == "__main__":
    unittest.main()
