#!/usr/bin/env bash
# Download, checksum and install the pinned gh-actions-lock extension.
#
# The extension is installed from, and keeps pointing into,
# ${RUNNER_TEMP:-/tmp}/verify-actions-lock/gh-actions-lock. For a local install
# that must last, set RUNNER_TEMP to a directory that is not temporary;
# otherwise `gh actions-lock` fails with "no such file or directory" once that
# directory is cleaned up.
set -euo pipefail

VERSION=v0.5.1
ASSET=linux-amd64
SHA256=94009f287cfcc046ff371824824c203a8a44c981ca2dac344052744897c29c3a

if [[ -n "${RUNNER_OS:-}" && "$RUNNER_OS" != "Linux" ]]; then
  echo "::error::verify-actions-lock supports Linux runners only (RUNNER_OS=$RUNNER_OS)."
  exit 1
fi
if [[ -n "${RUNNER_ARCH:-}" && "$RUNNER_ARCH" != "X64" ]]; then
  echo "::error::verify-actions-lock supports X64 runners only (RUNNER_ARCH=$RUNNER_ARCH)."
  exit 1
fi

dir="${RUNNER_TEMP:-/tmp}/verify-actions-lock/gh-actions-lock"
mkdir -p "$dir"

gh release download "$VERSION" -R github/gh-actions-lock -p "$ASSET" -O "$dir/gh-actions-lock" --clobber
echo "$SHA256  $dir/gh-actions-lock" | sha256sum -c -
chmod +x "$dir/gh-actions-lock"

# Remove any previously installed actions-lock so a stale one is never used.
exts=$(gh extension list) || exts=""
if grep -qE '^gh actions-lock([[:space:]]|$)' <<<"$exts"; then
  gh extension remove actions-lock
fi

(cd "$dir" && gh extension install .)
echo "Installed gh-actions-lock $VERSION ($ASSET)."
