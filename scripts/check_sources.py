#!/usr/bin/env python3
"""Check the original PDF bytes against the committed SHA-256 inventory."""
import argparse
import hashlib
from pathlib import Path
import re
import sys

DEFAULT_SOURCE = Path(__file__).resolve().parents[1] / "sources" / "openai"


def verify_directory(directory: Path) -> list[str]:
    manifest = directory / "SHA256SUMS"
    expected: dict[str, str] = {}
    for line_number, line in enumerate(manifest.read_text(encoding="utf-8").splitlines(), 1):
        if not line:
            continue
        match = re.fullmatch(r"([0-9a-fA-F]{64})  ([^/\\]+\.pdf)", line)
        if not match:
            raise ValueError(f"Invalid checksum entry at line {line_number}")
        digest, filename = match.groups()
        if filename in expected:
            raise ValueError(f"Duplicate checksum entry: {filename}")
        expected[filename] = digest.lower()
    if not expected:
        raise ValueError("Manifest contains no PDF entries")
    actual = {p.name for p in directory.iterdir() if p.is_file() and p.suffix.lower() == ".pdf"}
    if set(expected) != actual:
        raise ValueError(
            f"PDF inventory mismatch; missing={sorted(set(expected) - actual)}, "
            f"unlisted={sorted(actual - set(expected))}"
        )
    for filename, digest in expected.items():
        path = directory / filename
        if path.is_symlink():
            raise ValueError(f"Unexpected symbolic link: {filename}")
        with path.open("rb") as handle:
            result = hashlib.file_digest(handle, "sha256").hexdigest()
        if result != digest:
            raise ValueError(f"SHA-256 mismatch: {filename}")
    return sorted(expected)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", nargs="?", type=Path, default=DEFAULT_SOURCE)
    args = parser.parse_args()
    try:
        for name in verify_directory(args.directory):
            print(f"OK: {name}")
    except (OSError, ValueError) as error:
        print(f"FAIL: {error}", file=sys.stderr)
        return 1
    print("Source integrity checks passed; mathematical validity not assessed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
