#!/bin/sh
# claude-cleaner for macOS, one command in Terminal:
#
#   curl -fsSL https://raw.githubusercontent.com/mttzzz/claude-cleaner-dist/main/mac.sh | sh
#
# Picks the build for this Mac, starts the menu in this Terminal and deletes
# the download when the menu closes. curl sets no quarantine flag, so
# Gatekeeper does not stop the unsigned binary.
set -eu
base=https://github.com/mttzzz/claude-cleaner-dist/releases/latest/download
arch=arm64
# An Intel Mac; a shell under Rosetta on Apple silicon still gets the native build.
if [ "$(uname -m)" = x86_64 ] && [ "$(sysctl -in sysctl.proc_translated)" != 1 ]; then
  arch=amd64
fi
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT INT TERM
echo "Скачиваю claude-cleaner..."
curl -fsSL -o "$dir/claude-cleaner" "$base/claude-cleaner-darwin-$arch"
chmod +x "$dir/claude-cleaner"
"$dir/claude-cleaner" </dev/tty
