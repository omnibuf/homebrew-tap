#!/usr/bin/env python3
"""Verify all multi-arch release tarballs referenced by Formula/*.rb."""

from __future__ import annotations

import hashlib
import io
import os
import re
import struct
import sys
import tarfile
import time
import urllib.request
from pathlib import Path

EXPECTED_TARGETS = ("darwin-arm64", "darwin-amd64", "linux-arm64", "linux-amd64")
FORMULA_TARGETS = {
    "omnibuf-sqlite": ("darwin-arm64", "linux-arm64", "linux-amd64"),
}
SHARED_LIB_FORMULAS = {
    "omnibuf-sqlite": ("omnibuf.dylib", "omnibuf.so"),
}

PAIR_RE = re.compile(
    r'url\s+"([^"]+)"\s*\n\s*sha256\s+"([0-9a-fA-F]{64})"',
    re.MULTILINE,
)
VERSION_RE = re.compile(r'^\s*version\s+"([^"]+)"', re.MULTILINE)


def download_bytes(url: str, attempts: int = 3) -> bytes:
    headers = {"User-Agent": "omnibuf-homebrew-tap-verifier"}
    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if token and "github.com" in url:
        headers["Authorization"] = f"Bearer {token}"

    last_err: Exception | None = None
    for attempt in range(1, attempts + 1):
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=60) as resp:
                return resp.read()
        except Exception as exc:  # noqa: BLE001
            last_err = exc
            if attempt < attempts:
                time.sleep(attempt * 5)
    raise RuntimeError(f"failed to download {url}: {last_err}")


def detect_target(url: str) -> str:
    for target in EXPECTED_TARGETS:
        if target in url:
            return target
    raise RuntimeError(f"could not determine OS/arch target from URL: {url}")


def verify_binary_header(data: bytes, target: str, label: str) -> None:
    if len(data) < 20:
        raise RuntimeError(f"{label}: binary too short ({len(data)} bytes)")

    if target.startswith("darwin-"):
        magic = data[:4]
        expected_cpu = 0x0100000C if target == "darwin-arm64" else 0x01000007
        if magic == b"\xcf\xfa\xed\xfe":  # MH_MAGIC_64 (little-endian)
            (cputype,) = struct.unpack_from("<I", data, 4)
            if cputype != expected_cpu:
                raise RuntimeError(
                    f"{label}: expected Mach-O cputype 0x{expected_cpu:08x} for {target}, got 0x{cputype:08x}"
                )
            return
        if magic == b"\xca\xfe\xba\xbe":  # FAT_MAGIC (big-endian universal binary)
            (nfat_arch,) = struct.unpack_from(">I", data, 4)
            cpus = [
                struct.unpack_from(">I", data, 8 + i * 20)[0]
                for i in range(nfat_arch)
                if 8 + (i + 1) * 20 <= len(data)
            ]
            if expected_cpu not in cpus:
                raise RuntimeError(
                    f"{label}: universal Mach-O missing cputype 0x{expected_cpu:08x} for {target}"
                )
            return
        raise RuntimeError(f"{label}: expected Mach-O header for {target}, got {magic.hex()}")

    if data[:4] != b"\x7fELF" or data[4] != 2:
        raise RuntimeError(f"{label}: expected 64-bit ELF header for {target}, got {data[:5].hex()}")
    endian = "<" if data[5] == 1 else ">"
    (e_machine,) = struct.unpack_from(f"{endian}H", data, 18)
    expected_machine = 183 if target == "linux-arm64" else 62
    if e_machine != expected_machine:
        raise RuntimeError(
            f"{label}: expected ELF e_machine {expected_machine} for {target}, got {e_machine}"
        )


def verify_formula(formula_path: Path) -> None:
    text = formula_path.read_text(encoding="utf-8")
    version_match = VERSION_RE.search(text)
    if not version_match:
        raise RuntimeError(f"{formula_path}: missing version declaration")
    version = version_match.group(1)
    expected_bin = formula_path.stem
    expected_targets = FORMULA_TARGETS.get(formula_path.stem, EXPECTED_TARGETS)
    shared_libs = SHARED_LIB_FORMULAS.get(formula_path.stem)

    pairs = PAIR_RE.findall(text)
    if len(pairs) != len(expected_targets):
        raise RuntimeError(
            f"{formula_path}: expected {len(expected_targets)} url/sha256 pairs, found {len(pairs)}"
        )

    seen_targets: set[str] = set()
    for url, expected_sha in pairs:
        target = detect_target(url)
        seen_targets.add(target)

        if f"/v{version}/" not in url:
            raise RuntimeError(f"{formula_path}: URL {url} does not match version {version}")

        archive_bytes = download_bytes(url)
        actual_sha = hashlib.sha256(archive_bytes).hexdigest()
        if actual_sha != expected_sha.lower():
            raise RuntimeError(
                f"{formula_path} ({target}): sha256 mismatch: expected {expected_sha.lower()}, got {actual_sha}"
            )

        member_name = (
            (shared_libs[0] if target.startswith("darwin-") else shared_libs[1])
            if shared_libs
            else expected_bin
        )

        with tarfile.open(fileobj=io.BytesIO(archive_bytes), mode="r:gz") as tf:
            members = [m for m in tf.getmembers() if m.isfile()]
            bin_member = next(
                (m for m in members if Path(m.name).name == member_name),
                None,
            )
            if bin_member is None:
                names = [m.name for m in members]
                raise RuntimeError(
                    f"{formula_path} ({target}): expected artifact '{member_name}' not found in archive ({names})"
                )
            if not shared_libs and (bin_member.mode & 0o111) == 0:
                raise RuntimeError(
                    f"{formula_path} ({target}): binary '{bin_member.name}' is not executable (mode {oct(bin_member.mode)})"
                )
            extracted = tf.extractfile(bin_member)
            if extracted is None:
                raise RuntimeError(f"{formula_path} ({target}): could not read '{bin_member.name}'")
            verify_binary_header(extracted.read(), target, f"{formula_path.name} [{target}]")

        print(f"OK  {formula_path.name} {version} [{target}] ({len(archive_bytes)} bytes)")

    missing = set(expected_targets) - seen_targets
    if missing:
        raise RuntimeError(f"{formula_path}: missing targets: {sorted(missing)}")


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    formulas = sorted((root / "Formula").glob("*.rb"))
    if not formulas:
        raise RuntimeError("no formulas found under Formula/")
    total = 0
    for formula in formulas:
        verify_formula(formula)
        total += len(FORMULA_TARGETS.get(formula.stem, EXPECTED_TARGETS))
    print(f"Verified {total} release artifacts across {len(formulas)} formulas.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
