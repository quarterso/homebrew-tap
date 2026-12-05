#!/usr/bin/env python3
"""Regenerate a Quarter Homebrew formula from an attested release.

Usage: update-formula.py <tool> <tag>
  <tool>  repo short name under quarterso, e.g. "ingest" or "guard"
  <tag>   release tag, e.g. "v0.3.2"

Checksums come ONLY from the release's SHA256SUMS file, and only after that
file's build-provenance attestation verifies against the tool's release
workflow. If the attestation does not verify, this script refuses (exit 1)
and writes nothing. Standard library only.
"""

import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
FORMULA_DIR = REPO_ROOT / "Formula"

# Per-tool metadata used only for human-readable fields.
TOOLS = {
    "ingest": {
        "binary": "quarter-ingest",
        "klass": "QuarterIngest",
        "desc": "Read bank and payment exports into records that cite their source line",
    },
    "guard": {
        "binary": "quarter-guard",
        "klass": "QuarterGuard",
        "desc": "Check Python, JavaScript and TypeScript code for money mistakes",
    },
    "receipts": {
        "binary": "quarter-receipt",
        "klass": "QuarterReceipt",
        "desc": "Sign answers as receipts and verify them offline",
    },
}


def run(cmd, **kw):
    print("+ " + " ".join(cmd), file=sys.stderr)
    return subprocess.run(cmd, check=True, text=True, capture_output=True, **kw)


def pick(assets, *needles):
    """Return the single asset name containing all needles."""
    hits = [a for a in assets if all(n in a for n in needles)]
    if len(hits) != 1:
        raise SystemExit(
            f"expected exactly one asset matching {needles}, got {hits}"
        )
    return hits[0]


def main():
    if len(sys.argv) != 3:
        raise SystemExit("usage: update-formula.py <tool> <tag>")
    tool, tag = sys.argv[1], sys.argv[2]
    if tool not in TOOLS:
        raise SystemExit(f"unknown tool {tool!r}; known: {sorted(TOOLS)}")
    if not tag.startswith("v"):
        raise SystemExit(f"tag must start with 'v', got {tag!r}")
    meta = TOOLS[tool]
    version = tag[1:]
    repo = f"quarterso/{tool}"
    workflow = f"quarterso/{tool}/.github/workflows/release.yml"

    # Asset names come from the actual release, never guessed.
    assets_raw = run(
        ["gh", "release", "view", tag, "-R", repo, "--json", "assets",
         "-q", ".assets[].name"]
    ).stdout.split()
    darwin_arm = pick(assets_raw, "aarch64-apple-darwin")
    darwin_intel = pick(assets_raw, "x86_64-apple-darwin")
    linux_intel = pick(assets_raw, "x86_64-unknown-linux-gnu")

    with tempfile.TemporaryDirectory() as td:
        td = Path(td)
        run(["gh", "release", "download", tag, "-R", repo,
             "-p", "SHA256SUMS", "-D", str(td)])
        sums_path = td / "SHA256SUMS"

        # REFUSE unless build-provenance attestation verifies.
        try:
            run(["gh", "attestation", "verify", str(sums_path),
                 "--repo", repo, "--signer-workflow", workflow])
        except subprocess.CalledProcessError as e:
            sys.stderr.write(e.stdout or "")
            sys.stderr.write(e.stderr or "")
            raise SystemExit(
                f"attestation verify FAILED for {repo} {tag}; refusing to "
                f"write formula"
            )

        shasum = {}
        for line in sums_path.read_text().splitlines():
            line = line.strip()
            if not line:
                continue
            digest, name = re.split(r"\s+", line, maxsplit=1)
            shasum[name.lstrip("*").strip()] = digest

    def sha_for(asset):
        if asset not in shasum:
            raise SystemExit(f"{asset} not found in SHA256SUMS")
        return shasum[asset]

    def url(asset):
        return (f"https://github.com/{repo}/releases/download/{tag}/{asset}")

    test_lines = [
        '    assert_match version.to_s, '
        'shell_output("#{bin}/' + meta["binary"] + ' --version")',
    ]
    if tool == "receipts":
        # quarter-receipt has no --version flag yet: check its commands and that keygen writes a key.
        test_lines = [
            '    assert_match "verify", shell_output("#{bin}/' + meta["binary"] + ' help")',
            '    assert_match(/"key":"\\h{64}"/, shell_output("#{bin}/' + meta["binary"] + ' keygen #{testpath}/key"))',
        ]
    if tool == "guard":
        test_lines += [
            '    # Money read through a float trips rule C1; guard then exits 1.',
            '    (testpath/"bad.py").write '
            '"amount = float(data[\\"amount\\"])\\n"',
            '    shell_output("#{bin}/' + meta["binary"]
            + ' check #{testpath}/bad.py", 1)',
        ]

    # No explicit `version` stanza: the download URLs encode the tag
    # (quarter-<tool>-v<ver>-<target>), so Homebrew scans the version from the
    # URL. An explicit `version` would be flagged redundant by
    # `brew audit --strict`. `version.to_s` in the test still resolves to the
    # scanned value.
    rb = f'''class {meta["klass"]} < Formula
  desc "{meta["desc"]}"
  homepage "https://quarterfi.com/tools/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "{url(darwin_arm)}"
      sha256 "{sha_for(darwin_arm)}"
    end
    on_intel do
      url "{url(darwin_intel)}"
      sha256 "{sha_for(darwin_intel)}"
    end
  end

  on_linux do
    on_intel do
      url "{url(linux_intel)}"
      sha256 "{sha_for(linux_intel)}"
    end
  end

  def install
    bin.install "{meta["binary"]}"
  end

  test do
{chr(10).join(test_lines)}
  end
end
'''

    FORMULA_DIR.mkdir(parents=True, exist_ok=True)
    out = FORMULA_DIR / f"{meta['binary']}.rb"
    out.write_text(rb)
    print(f"wrote {out} (version {version})", file=sys.stderr)


if __name__ == "__main__":
    main()
