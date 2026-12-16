"""Intentionally vulnerable Python fixture for OpenGrep verification."""

import subprocess


def run_unsafe(cmd: str) -> None:
    subprocess.run(cmd, shell=True, check=False)
