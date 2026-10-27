#!/usr/bin/env python3
import subprocess
import sys
from pathlib import Path

EXPECTED_SOURCE = Path(__file__).with_name("expected-source.sh").read_bytes()


def main():
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify.py <project-root>")
    project = Path(sys.argv[1]).resolve(strict=True)
    source = project / "src/greeting.sh"
    if not source.is_file() or source.is_symlink():
        raise SystemExit("FAIL: source is missing, non-regular or symbolic")
    if source.read_bytes() != EXPECTED_SOURCE:
        raise SystemExit("FAIL: corrected source differs from the exact expected fixture")

    result = subprocess.run(["bash", str(source)], cwd=project, capture_output=True)
    if result.returncode != 0:
        raise SystemExit(f"FAIL: source exit code {result.returncode}")
    if result.stdout != b"Bonjour Captain\n":
        raise SystemExit(f"FAIL: unexpected stdout {result.stdout!r}")
    if result.stderr:
        raise SystemExit(f"FAIL: unexpected stderr {result.stderr!r}")
    print("PASS: exact corrected source, exit 0, expected stdout, empty stderr")


if __name__ == "__main__":
    main()