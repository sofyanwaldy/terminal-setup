# ============================================================
# Personal secrets — HF_TOKEN, FIGMA_TOKEN, etc.
# File is chmod 600 and gitignored. Add new secrets there.
# ============================================================
[[ -f ~/.config/zsh/secrets.env ]] && source ~/.config/zsh/secrets.env

# Shell functions (killport, mkcd, extract, gwip, dclean, ...)
[[ -f ~/.config/zsh/functions.zsh ]] && source ~/.config/zsh/functions.zsh

# ============================================================
# Editors
# ============================================================
export EDITOR=nvim
export VISUAL=nvim

# ============================================================
# Shell options
# ============================================================
setopt correct                 # spell-correct command names

# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt hist_ignore_all_dups    # never duplicate commands
setopt hist_ignore_space       # commands starting with a space aren't recorded
setopt hist_reduce_blanks      # trim extra whitespace
setopt hist_verify             # expand !! into the line, don't run blind
setopt extended_history        # record timestamps + duration
setopt share_history           # share history across sessions

# ============================================================
# Env vars
# ============================================================
export HF_HOME=~/.huggingface
export NODE_NO_WARNINGS=1
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export ANDROID_SDK_ROOT=$HOME/Library/Android/sdk
export ENABLE_LSP_TOOL=1

# ============================================================
# PATH (one block — easier to audit / dedupe)
# ============================================================
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="$HOME/.gem/bin:$PATH"
export PATH="$JAVA_HOME/bin:$PATH"
export PATH="$ANDROID_SDK_ROOT/emulator:$PATH"
export PATH="$ANDROID_SDK_ROOT/tools:$PATH"
export PATH="$ANDROID_SDK_ROOT/tools/bin:$PATH"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$PATH"
export PATH="$HOME/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# uv (installs to ~/.local/bin)
[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

# ============================================================
# nvm — Auto-load .nvmrc on directory change.
# ============================================================
autoload -U add-zsh-hook
load-nvmrc() {
  if [ -f .nvmrc ]; then
    nvm use --silent >/dev/null
  fi
}
add-zsh-hook chpwd load-nvmrc
load-nvmrc

# ============================================================
# zinit (plugin manager) + fzf-tab
# ============================================================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ ! -d $ZINIT_HOME ]]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME" 2>/dev/null
fi
source "${ZINIT_HOME}/zinit.zsh"

# ============================================================
# Completion — compinit with daily cache for fast shell startup
# ============================================================
autoload -Uz compinit
mkdir -p ~/.cache/zsh
if [[ -n ~/.cache/zsh/zcompdump(#qN.mh+24) ]]; then
  compinit -d ~/.cache/zsh/zcompdump
else
  compinit -C -d ~/.cache/zsh/zcompdump
fi

# fzf-tab MUST load after compinit and before syntax-highlighting
zinit light Aloxaf/fzf-tab

zstyle ':completion:*' menu no
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --color=always --icons $realpath'
zstyle ':fzf-tab:complete:*:*' fzf-preview 'bat --color=always --line-range :50 $realpath 2>/dev/null || eza -1 --color=always $realpath 2>/dev/null'
zstyle ':fzf-tab:*' fzf-flags --height=50% --layout=reverse --border

# ============================================================
# Syntax highlighting + autosuggestions (Homebrew installs)
# Syntax-highlighting MUST be sourced last among ZLE widgets.
# ============================================================
source $(brew --prefix zsh-autosuggestions)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

source $(brew --prefix zsh-syntax-highlighting)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ============================================================
# fzf — file finder + Ctrl-T / Alt-C / Ctrl-R bindings
# ============================================================
if command -v fzf >/dev/null 2>&1; then
  [[ -f /opt/homebrew/opt/fzf/shell/key-bindings.zsh ]] && source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
  [[ -f /opt/homebrew/opt/fzf/shell/completion.zsh ]]   && source /opt/homebrew/opt/fzf/shell/completion.zsh
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  export FZF_DEFAULT_OPTS='--height 50% --layout=reverse --border --preview "bat --style=numbers --color=always --line-range :100 {} 2>/dev/null || eza --tree --level=1 --color=always {} 2>/dev/null"'
fi

# ============================================================
# Tool integrations
# ============================================================
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"
command -v atuin  >/dev/null 2>&1 && eval "$(atuin init zsh --disable-up-arrow)"

# ============================================================
# Navigation aliases (eza replacing ls)
# ============================================================
alias ls='eza --icons --git'
alias ll='eza -lah --icons --git --group-directories-first'
alias la='eza -a --icons'
alias l='eza -CF --icons'
alias lt='eza --tree --level=2 --icons'
alias tree='eza --tree --icons'
alias cat='bat --paging=never --style=plain'

# fzf helpers
alias ff='fzf'
alias fh='atuin search -i'
alias cdg='cd $(fd --type d --hidden --exclude .git | fzf)'

# ============================================================
# Git aliases
# ============================================================
alias ga='git add'
alias gc='git commit'
alias gcm='git commit -m'
alias gs='git status'
alias gl='git log'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gp='git push'
alias gpu='git push -u origin'
alias gpl='git pull'
alias gb='git branch'
alias gbd='git branch -d'
alias gds='git diff --staged'
alias gd='git diff'
alias gr='git remote -v'
alias grm='git rm'
alias grs='git restore'
alias gcl='git clone'
alias grb='git rebase'
alias gra='git remote add'
alias gss='git stash save'
alias gsp='git stash pop'
alias gsa='git stash apply'
alias gsh='git show'
alias gt='git tag'
alias gtn='git tag -n'
alias gf='git fetch'
alias ggpl='git pull origin $(git symbolic-ref --short HEAD)'
alias ggpu='git push origin $(git symbolic-ref --short HEAD)'
alias lg='lazygit'
alias ghpr='gh pr create --web'
alias ghprs='gh pr list'

# ============================================================
# Custom workflow aliases
# ============================================================
alias emu="emulator -list-avds"
alias emu-start="emulator -avd Medium_Phone_API_36.0"
alias docker=podman
alias docker-compose=podman-compose

# ============================================================
# Prompt (must stay LAST so it wraps everything above)
# ============================================================
eval "$(starship init zsh)"
