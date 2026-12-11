#!/usr/bin/env python3
"""Verify every entry in data/MANIFEST.json matches its file size and SHA-256."""
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / "data" / "MANIFEST.json"

def main() -> int:
    data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    paths = [entry["file"] for entry in data.values()]
    actual = {str(p.relative_to(ROOT)) for p in (ROOT / "data/raw").rglob("*") if p.is_file()}
    if set(paths) != actual or len(paths) != len(actual):
        print("FAIL: manifest must list every raw input exactly once")
        return 1
    fail = 0
    for key, entry in data.items():
        path = ROOT / entry["file"]
        if not path.is_file():
            print(f"FAIL [{key}]: missing {entry['file']}")
            fail = 1
            continue
        raw = path.read_bytes()
        sha = hashlib.sha256(raw).hexdigest()
        if sha != entry["sha256"]:
            print(f"FAIL [{key}]: sha256 mismatch ({sha} != {entry['sha256']})")
            fail = 1
        elif len(raw) != entry["bytes"]:
            print(f"FAIL [{key}]: byte length mismatch ({len(raw)} != {entry['bytes']})")
            fail = 1
        else:
            print(f"OK   [{key}]: {entry['file']} ({len(raw)} bytes)")
    return fail

if __name__ == "__main__":
    sys.exit(main())
