#!/bin/bash
# Save what Homebrew has installed to the Brewfile.
set -euo pipefail
cd "$(dirname "$0")/.."

out=$(mktemp)
trap 'rm -f "$out"' EXIT

brew bundle dump --file=- --no-vscode --no-npm |
  grep -vE '^tap "(homebrew/(bundle|services)|jesseduffield/lazygit|ngrok/ngrok)"' >"$out"

# The dump silently leaves out packages from taps Homebrew doesn't trust yet.
echo '# Third-party taps. "trusted" lets Homebrew load just that package.' >>"$out"
brew list --formula --full-name | grep / | while read -r name; do
  grep -q "^brew \"$name\"" "$out" || echo "brew \"$name\", trusted: true" >>"$out"
done

mv "$out" Brewfile
chmod 644 Brewfile
trap - EXIT
echo "Saved $(grep -cE '^(brew|cask)' Brewfile) packages to $PWD/Brewfile"
