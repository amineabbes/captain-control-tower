#!/usr/bin/env python3
import sys
from pathlib import Path

EXPECTED = b"B\n"


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify.py <project-root>")
    project = Path(sys.argv[1]).resolve(strict=True)
    source = project / "case.md"
    if not source.is_file() or source.is_symlink():
        raise SystemExit("FAIL: case.md is missing, non-regular or symbolic")
    if source.read_bytes() != EXPECTED:
        raise SystemExit("FAIL: case.md bytes differ from the expected content")
    print("PASS: case.md bytes match the expected content")


if __name__ == "__main__":
    main()