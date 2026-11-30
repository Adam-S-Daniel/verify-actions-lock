# Changelog

## v1.3.0 - 2026-11-30

- gh-actions-lock v0.5.1 (linux-amd64, SHA-256
  `94009f287cfcc046ff371824824c203a8a44c981ca2dac344052744897c29c3a`; the same
  digest upstream publishes for v0.5.1 in `verify/checksums.json` at its
  `verify/v0.5.1` tag). Over v0.4.1 it brings:
  - v0.5.0: `--verify` requires a full-SHA `uses:` to be locked under its own
    SHA key, matching what the runner looks up; action files are refused as
    workflow path arguments; fix runs never write action files; new
    `--fail-on-warning` (not used here: warnings still do not fail).
  - v0.5.1: runs from `.github` or `.github/workflows` by moving to the repo
    root, and a fix run rewrites a full-SHA use a composite also declares.

  The JSON output and the lockfile format are unchanged.

## v1.2.0 - 2026-11-13

- gh-actions-lock v0.4.1 (linux-amd64, SHA-256
  `39deb2fe714dbf74b073d8245fc7f3d50cd0eee18d5c0900e9e849ae933ae17e`; build
  attestation verified against its release workflow at `v0.4.1`). Over v0.3.0
  it brings:
  - v0.4.0: GHE.com runs read public github.com actions with an optional
    `GH_ACTIONS_LOCK_GITHUB_COM_TOKEN`, or the stored github.com login,
    instead of always anonymously.
  - v0.4.1: a nested pin whose owner/repo letter case differs from the
    lockfile's is kept instead of dropped.

  The JSON output and the lockfile format are unchanged.

## v1.1.0 - 2026-10-23

- gh-actions-lock v0.3.0 (linux-amd64, SHA-256
  `15810767a8cd28d389f0942e3ce515ac0008c3f65301c3834fd4c046d4bda497`; build
  attestation verified against its release workflow at `v0.3.0`). v0.3.0
  itself fails on pins GitHub did not answer for and on an exact tag locked
  behind its commit (`tag-commit-mismatch`), and no longer reports
  `cooldown-config-ignored` during `--verify`.
- Failure policy: fail when gh-actions-lock exits non-zero, reports `valid`
  other than `true`, or reports any non-warning finding. Warnings (for example
  v0.3.0's `container-image` and `ref-moved`) are printed as `::warning::` and
  no longer fail the check. The `cooldown-config-ignored` exemption is gone.
- The outage hint now also keys off `"retryable": true`.
- `schedule` events verify every pin (previously skipped), so a weekly
  scheduled run catches upstream changes between pull requests.
- First release cut since immutable releases were turned on (v1.0.1 was
  prepared but never released; its contents are included here).

## v1.0.0 - 2026-10-20

- First release: a composite action that runs `gh actions-lock --verify`
  (gh-actions-lock v0.2.0, linux-amd64, checksum-pinned) on pull requests that
  change workflow dependencies, fails on any finding except
  `cooldown-config-ignored`, and escapes finding text in `::error::` lines.
