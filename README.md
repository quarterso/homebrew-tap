# Quarter Homebrew tap

Homebrew formulae for Quarter's command-line tools.

## Install

```sh
brew install quarterso/tap/quarter-ingest
brew install quarterso/tap/quarter-guard
```

The tap shorthand `quarterso/tap` expands to this repository
(`github.com/quarterso/homebrew-tap`). The first `brew install` from the tap
taps it automatically; you can also tap it explicitly:

```sh
brew tap quarterso/tap
brew install quarter-ingest
```

The release binaries are published publicly, so installation needs no GitHub
token.

## Formulae

| Formula          | Tool                    | Version |
| ---------------- | ----------------------- | ------- |
| `quarter-ingest` | Reads bank and payment exports | 0.3.2   |
| `quarter-guard`  | Checks code for money mistakes | 0.3.0   |

Each formula downloads a prebuilt release binary pinned to an exact tag (one
per platform: macOS arm64, macOS x86_64, Linux x86_64). There are no source
builds, no Rust toolchain, and no bottles.

## How formulae are updated

Formulae are generated, never hand-edited, by `scripts/update-formula.py`:

```sh
scripts/update-formula.py ingest v0.3.2
scripts/update-formula.py guard  v0.3.0
```

For the given tool and tag the script:

1. downloads the release's `SHA256SUMS` with `gh release download`;
2. verifies that file's build-provenance attestation with
   `gh attestation verify --signer-workflow quarterso/<tool>/.github/workflows/release.yml`;
3. refuses (exit 1, writes nothing) if the attestation does not verify;
4. otherwise reads the per-platform `sha256` values straight from the attested
   `SHA256SUMS` and rewrites `Formula/quarter-<tool>.rb`.

Checksums therefore come **only** from an attested `SHA256SUMS`. No `sha256`
value in a formula is ever typed by hand. The script needs an authenticated
`gh`.

## License

Apache-2.0. See [LICENSE](LICENSE).
