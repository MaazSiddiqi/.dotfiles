#!/bin/sh
# Make the catppuccin status bar transparent. Runs after the theme loads.
clear_bg() { sed -E 's/bg=(#1e1e2e|#313244|colour237)/bg=default/g'; }

tmux set -g status-style "bg=default,fg=default"
tmux set -g status-bg default # the theme sets this, and it overrides status-style
tmux set -g status-right "$(tmux show -gv status-right | clear_bg)"
for o in window-status-style window-status-activity-style window-status-format window-status-current-format; do
  tmux setw -g "$o" "$(tmux show -gwv "$o" | clear_bg)"
done
