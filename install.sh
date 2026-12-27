#!/bin/bash
# Safe to run again.
cd "$(dirname "$0")" || exit 1

echo "[INFO] Installing Homebrew packages"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle || echo "[WARN] Some packages failed to install, see above"

echo "[INFO] Linking configs"
# These must be real folders. Otherwise stow links the whole folder here, and
# other apps' files (including logins) would end up in this public repo.
mkdir -p ~/.config/git ~/.config/btop ~/.config/lazygit ~/Library/LaunchAgents \
  ~/Library/Logs "$HOME/Library/Application Support/lazygit"
stow -t ~ . || exit 1
ln -sfn ~/.config/lazygit/config.yml "$HOME/Library/Application Support/lazygit/config.yml"

echo "[INFO] Installing tmux plugins"
if [[ ! -d ~/.tmux/plugins/tpm ]]; then
  git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi
~/.tmux/plugins/tpm/bin/install_plugins

echo "[INFO] Scheduling Homebrew updates"
agent=com.maaz.brew-update
launchctl print "gui/$(id -u)/$agent" &>/dev/null ||
  launchctl bootstrap "gui/$(id -u)" ~/Library/LaunchAgents/$agent.plist

echo "[INFO] Done. See the README for the steps that have to be done by hand."
