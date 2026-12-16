"""Clean Python fixture (0 expected OpenGrep findings)."""

from __future__ import annotations

import hashlib
import json
import subprocess


def run_safe(args: list[str]) -> str:
    res = subprocess.run(args, check=True, capture_output=True, text=True)
    return res.stdout


def parse_safe(raw: str) -> dict[str, object]:
    return dict(json.loads(raw))


def digest_safe(payload: bytes) -> str:
    return hashlib.sha256(payload).hexdigest()
