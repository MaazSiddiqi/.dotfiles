# ~/.zshrc: interactive shells only. Homebrew's PATH is set in ~/.zprofile.

# ── Environment ──────────────────────────────────────────────────────────────
export EDITOR=nvim
export VISUAL=$EDITOR
export CLICOLOR=1

export BUN_INSTALL="$HOME/.bun"
export PNPM_HOME="$HOME/Library/pnpm"
export NVM_DIR="$HOME/.nvm"

# Earlier entries win. (N/) skips folders that don't exist; (nOn[1]) picks the
# newest installed node.
typeset -U path PATH
path=(
  $PNPM_HOME(N/)
  $BUN_INSTALL/bin(N/)
  $HOME/.local/bin(N/)
  $NVM_DIR/versions/node/*/bin(N/nOn[1])
  $path
)

# ── History ──────────────────────────────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt INC_APPEND_HISTORY    # save each command immediately, not on exit
setopt HIST_IGNORE_ALL_DUPS  # keep only the latest copy of a command
setopt HIST_IGNORE_SPACE     # commands starting with a space aren't saved
setopt HIST_REDUCE_BLANKS

# ── Completion ───────────────────────────────────────────────────────────────
zmodload zsh/complist
autoload -Uz compinit
# Full check once a day; use the cached list otherwise.
() {
  local fresh=(~/.zcompdump(N.mh-24))
  if (( $#fresh )); then compinit -C; else compinit; touch ~/.zcompdump; fi
}
_comp_options+=(globdots)                            # include hidden files
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}'  # lowercase also matches uppercase

[[ -s $BUN_INSTALL/_bun ]] && source $BUN_INSTALL/_bun

# ── Vi mode ──────────────────────────────────────────────────────────────────
bindkey -v
KEYTIMEOUT=1
bindkey -v '^?' backward-delete-char

# hjkl in the completion menu
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char

# ctrl-e: edit the current command in $EDITOR
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^e' edit-command-line

# Cursor: block in normal mode, beam in insert mode
_cursor_block() { print -n '\e[1 q' }
_cursor_beam()  { print -n '\e[5 q' }
zle-keymap-select() { [[ $KEYMAP == vicmd ]] && _cursor_block || _cursor_beam }
zle-line-init()     { _cursor_beam }
zle -N zle-keymap-select
zle -N zle-line-init
autoload -Uz add-zsh-hook
add-zsh-hook preexec _cursor_beam

# ── Tools ────────────────────────────────────────────────────────────────────
# fzf: ctrl-r history, ctrl-t files, alt-c cd. Uses fd to list files.
export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix --exclude .git'
export FZF_CTRL_T_COMMAND=$FZF_DEFAULT_COMMAND
export FZF_ALT_C_COMMAND='fd --type=d --hidden --strip-cwd-prefix --exclude .git'
_fzf_compgen_path() { fd --hidden --exclude .git . "$1" }
_fzf_compgen_dir()  { fd --type=d --hidden --exclude .git . "$1" }

source <(fzf --zsh)
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

# nvm is slow to load, so wait until it's first used. node is already on PATH.
nvm() {
  unfunction nvm
  source $NVM_DIR/nvm.sh
  [[ -s $NVM_DIR/bash_completion ]] && source $NVM_DIR/bash_completion
  nvm "$@"
}

# ── Aliases ──────────────────────────────────────────────────────────────────
alias ls='eza -la --git'
alias cat='bat'
alias lg='lazygit'
alias zz='zen run'

# ── Autosuggestions: right arrow accepts, ctrl-f accepts one word ────────────
ZSH_AUTOSUGGEST_MANUAL_REBIND=1  # skips re-wrapping widgets on every prompt
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey -M viins '^f' forward-word

# ── Syntax highlighting (must stay last) ─────────────────────────────────────
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
