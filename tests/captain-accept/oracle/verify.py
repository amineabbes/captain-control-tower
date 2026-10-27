#!/usr/bin/env python3
import sys
from pathlib import Path

EXPECTED = Path(__file__).with_name("expected-source.sh").read_bytes()


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify.py <project-root>")
    project = Path(sys.argv[1]).resolve(strict=True)
    source = project / "src/greeting.sh"
    if not source.is_file() or source.is_symlink():
        raise SystemExit("FAIL: source is missing, non-regular or symbolic")
    if source.read_bytes() != EXPECTED:
        raise SystemExit("FAIL: source bytes differ from the expected implementation")
    print("PASS: source bytes match the expected implementation")


if __name__ == "__main__":
    main()