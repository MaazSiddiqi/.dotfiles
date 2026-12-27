#!/bin/bash
# macOS settings. Safe to run again. Some need a log out to take effect.
# Asks for your password for the firewall and Touch ID.

# ── Dock and Mission Control ─────────────────────────────────────────────────
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0
defaults write com.apple.dock expose-animation-duration -float 0.1
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock mineffect -string scale
defaults write com.apple.dock minimize-to-application -bool true
defaults write com.apple.dock mru-spaces -bool false # yabai needs a fixed order
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -float 41
defaults write com.apple.spaces spans-displays -bool false

# Hot corners: Mission Control, app windows, display sleep, desktop
defaults write com.apple.dock wvous-tl-corner -int 2
defaults write com.apple.dock wvous-tr-corner -int 3
defaults write com.apple.dock wvous-bl-corner -int 10
defaults write com.apple.dock wvous-br-corner -int 4

# ── Finder ───────────────────────────────────────────────────────────────────
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv # list view
defaults write com.apple.finder FXDefaultSearchScope -string SCcf # current folder
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder NewWindowTarget -string PfCm
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# ── Windows and appearance ───────────────────────────────────────────────────
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write NSGlobalDomain _HIHideMenuBar -bool true
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true
defaults write com.apple.universalaccess reduceMotion -bool true ||
  echo "[WARN] Turn on Reduce Motion in System Settings > Accessibility > Motion"

# ── Keyboard and trackpad ────────────────────────────────────────────────────
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 1.5
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true

killall Dock Finder

# ── Firewall and Touch ID for sudo (also inside tmux) ────────────────────────
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
sudo tee /etc/pam.d/sudo_local >/dev/null <<'PAM'
auth       optional       /opt/homebrew/lib/pam/pam_reattach.so ignore_ssh
auth       sufficient     pam_tid.so
PAM
