# =============================================================================
# ~/.zshrc — ultra-fast developer shell (no Oh My Zsh at startup)
# OMZ remains installed at ~/.oh-my-zsh if you want pieces later.
# =============================================================================

# -----------------------------------------------------------------------------
# Path
# -----------------------------------------------------------------------------
typeset -U path PATH
path=("$HOME/bin" "$HOME/.local/bin" "/usr/local/bin" $path)

# Instant Node (no nvm.sh) — full nvm loads on demand below
export NVM_DIR="$HOME/.nvm"
if [[ -s "$NVM_DIR/alias/default" ]]; then
  _nvm_ref="$(<"$NVM_DIR/alias/default")"
  [[ -s "$NVM_DIR/alias/$_nvm_ref" ]] && _nvm_ref="$(<"$NVM_DIR/alias/$_nvm_ref")"
  _nvm_bins=("$NVM_DIR"/versions/node/${_nvm_ref}*/bin(N/On))
  (( $#_nvm_bins )) && path=("$_nvm_bins[1]" $path)
  unset _nvm_ref _nvm_bins
fi

export GOROOT="${GOROOT:-/usr/local/go}"
export GOPATH="${GOPATH:-$HOME/go}"
path+=("$GOROOT/bin" "$GOPATH/bin")

# Flutter + Android SDK + Chrome (web)
export FLUTTER_ROOT="${FLUTTER_ROOT:-$HOME/flutter}"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
export ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
export CHROME_EXECUTABLE="${CHROME_EXECUTABLE:-/usr/bin/google-chrome}"
path=("$FLUTTER_ROOT/bin" "$ANDROID_HOME/cmdline-tools/latest/bin" "$ANDROID_HOME/platform-tools" $path)

# -----------------------------------------------------------------------------
# Core options
# -----------------------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt EXTENDED_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS HIST_SAVE_NO_DUPS HIST_VERIFY
setopt INC_APPEND_HISTORY SHARE_HISTORY
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT
setopt CORRECT INTERACTIVE_COMMENTS NO_BEEP
setopt PROMPT_SUBST

# -----------------------------------------------------------------------------
# Fast completion (cached dump, skip security audit)
# -----------------------------------------------------------------------------
autoload -Uz compinit
_zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"
# Rebuild dump at most once per day; otherwise use -C (no audit)
if [[ ! -s $_zcompdump || -n $_zcompdump(#qN.mh+24) ]]; then
  compinit -d "$_zcompdump"
else
  compinit -C -d "$_zcompdump"
fi
unset _zcompdump

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' rehash true

# -----------------------------------------------------------------------------
# Lightweight prompt (robbyrussell-style, no OMZ)
# -----------------------------------------------------------------------------
autoload -Uz colors && colors

_git_prompt_info() {
  # Fast path: not a git repo
  git rev-parse --is-inside-work-tree &>/dev/null || return
  local branch
  branch="$(git symbolic-ref --quiet --short HEAD 2>/dev/null \
    || git describe --tags --exact-match 2>/dev/null \
    || git rev-parse --short HEAD 2>/dev/null)" || return
  echo "%{$fg[blue]%}git:(%{$fg[red]%}${branch}%{$fg[blue]%})%{$reset_color%}"
}

PROMPT='%(?:%{$fg[green]%}➜ :%{$fg[red]%}➜ ) %{$fg[cyan]%}%c%{$reset_color%} $(_git_prompt_info) '

# -----------------------------------------------------------------------------
# zoxide + fzf (small; keep eager)
# -----------------------------------------------------------------------------
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

if (( $+commands[fd] )); then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --info=inline --bind=ctrl-/:toggle-preview'
# Ctrl-T: preview files  |  Alt-C: preview dir tree  |  Ctrl-R: show full command on '?'
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {} 2>/dev/null || ls -la {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {} 2>/dev/null | head -100'"
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"

# Ctrl-T files, Ctrl-R history, Alt-C cd, `**<Tab>` completion
if (( $+commands[fzf] )); then
  source <(fzf --zsh 2>/dev/null) 2>/dev/null || {
    [[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]] && source /usr/share/doc/fzf/examples/key-bindings.zsh
    [[ -f /usr/share/doc/fzf/examples/completion.zsh ]] && source /usr/share/doc/fzf/examples/completion.zsh
  }
fi

# direnv: per-project env vars from .envrc (run `direnv allow` once per project)
(( $+commands[direnv] )) && eval "$(direnv hook zsh)"

# bat as man pager (colored man pages)
(( $+commands[bat] )) && export MANPAGER="sh -c 'col -bx | bat -l man -p'" MANROFFOPT='-c'

# -----------------------------------------------------------------------------
# Lazy nvm
# -----------------------------------------------------------------------------
_ensure_nvm_loaded() {
  typeset -f nvm_find_nvmrc >/dev/null 2>&1 && return 0
  [[ -s "$NVM_DIR/nvm.sh" ]] || return 1
  unset -f nvm 2>/dev/null
  # shellcheck disable=SC1091
  . "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && . "$NVM_DIR/bash_completion"
}

nvm() {
  unset -f nvm
  _ensure_nvm_loaded || return 1
  nvm "$@"
}

_load_nvmrc() {
  [[ -f .nvmrc ]] || return 0
  _ensure_nvm_loaded || return 1
  local wanted
  wanted="$(nvm version "$(tr -dc '[:print:]' <.nvmrc)")"
  [[ "$wanted" == "N/A" ]] && { nvm install; return; }
  [[ "$wanted" != "$(nvm version)" ]] && nvm use --silent
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _load_nvmrc
[[ -f .nvmrc ]] && _load_nvmrc

# -----------------------------------------------------------------------------
# Defer autosuggestions + syntax-highlighting until after first prompt
# -----------------------------------------------------------------------------
_zsh_load_deferred() {
  precmd_functions=(${precmd_functions:#_zsh_load_deferred})
  unfunction _zsh_load_deferred 2>/dev/null

  local base="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins"
  [[ -f $base/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
    source $base/zsh-autosuggestions/zsh-autosuggestions.zsh
  [[ -f $base/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
    source $base/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
}
precmd_functions=(_zsh_load_deferred $precmd_functions)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# -----------------------------------------------------------------------------
# Editor / locale
# -----------------------------------------------------------------------------
export EDITOR='nvim'
export VISUAL="$EDITOR"
export PAGER='less'
export LESS='-R'
export LANG="${LANG:-en_US.UTF-8}"
export LC_ALL="${LC_ALL:-en_US.UTF-8}"
(( $+commands[cursor] )) && export GIT_EDITOR="${GIT_EDITOR:-nvim}"

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
if (( $+commands[eza] )); then
  alias ls='eza --group-directories-first'
  alias ll='eza -lah --group-directories-first --git'
  alias la='eza -a --group-directories-first'
  alias lt='eza --tree --level=2 --group-directories-first'
  alias ltree='eza --tree --group-directories-first'
fi

if (( $+commands[bat] )); then
  alias cat='bat --paging=never'
  alias batp='bat'
elif (( $+commands[batcat] )); then
  alias bat='batcat'
  alias cat='batcat --paging=never'
  alias batp='batcat'
fi

(( $+commands[rg] )) && alias rgi='rg -i' && alias rgl='rg -l'
alias grepc='grep --color=auto'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
alias d='dirs -v'
alias 1='cd -1'
alias 2='cd -2'
alias 3='cd -3'

alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit'
alias gcm='git commit -m'
alias gca='git commit --amend --no-edit'
alias gp='git push'
alias gpl='git pull --rebase'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -20'
alias gst='git stash'
alias gstp='git stash pop'
alias gsw='git switch'
alias gsw-='git switch -'
alias grs='git restore'
alias gfu='git commit --fixup'
alias gri='git rebase -i --autosquash'
alias gwip='git add -A && git commit -m "wip" --no-verify'
alias gundo='git reset --soft HEAD~1'
(( $+commands[lazygit] )) && alias lg='lazygit'
(( $+commands[btop] )) && alias top='btop'
alias ts='tmux-sessionizer'

alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlogs='docker logs -f --tail=100'
alias dex='docker exec -it'

alias zshconfig='${EDITOR:-nvim} ~/.zshrc'
alias zshreload='source ~/.zshrc'
alias path='echo -e ${PATH//:/\\n}'
alias ports='ss -tulpn'
alias please='sudo $(fc -ln -1)'

alias vim='nvim'
alias vi='nvim'
alias v='nvim'

alias mkcd='(){ mkdir -p "$1" && cd "$1"; }'

# -----------------------------------------------------------------------------
# ranger — terminal file explorer (cd into last dir on quit)
# -----------------------------------------------------------------------------
ranger_cd() {
  local temp_file chosen_dir
  temp_file="$(mktemp -t "ranger_cd.XXXXXXXXXX")" || return
  ranger --choosedir="$temp_file" -- "${@:-$PWD}"
  if chosen_dir="$(<"$temp_file")" && [[ -n $chosen_dir && $chosen_dir != $PWD ]]; then
    cd -- "$chosen_dir"
  fi
  rm -f -- "$temp_file"
}
alias r='ranger_cd'
alias ranger='ranger_cd'
# Ctrl-O → open ranger (elite muscle memory)
bindkey -s '^o' 'ranger_cd\n'

if (( $+commands[wl-copy] )); then
  alias copy='wl-copy'
  alias paste='wl-paste'
elif (( $+commands[xclip] )); then
  alias copy='xclip -selection clipboard'
  alias paste='xclip -selection clipboard -o'
fi

# -----------------------------------------------------------------------------
# Helpers
# -----------------------------------------------------------------------------
groot() {
  local root
  root="$(git rev-parse --show-toplevel 2>/dev/null)" || {
    echo "Not inside a git repository" >&2
    return 1
  }
  cd "$root"
}
alias cdg='groot'

fe() {
  local file preview
  if (( $+commands[bat] )); then
    preview='bat --color=always --style=numbers --line-range=:200 {}'
  elif (( $+commands[batcat] )); then
    preview='batcat --color=always --style=numbers --line-range=:200 {}'
  else
    preview='head -200 {}'
  fi
  file="$(fzf --preview "$preview")" || return
  ${EDITOR:-nvim} "$file"
}

fcd() {
  local dir
  dir="$(fd --type d --hidden --follow --exclude .git 2>/dev/null | fzf)" || return
  cd "$dir"
}

# Fuzzy-switch git branch (local + remote), with log preview
fbr() {
  local branch
  branch="$(git branch --all --sort=-committerdate --format='%(refname:short)' 2>/dev/null \
    | grep -v HEAD \
    | fzf --preview 'git log --oneline --graph --color=always -20 {}')" || return
  git switch "${branch#origin/}"
}

# Fuzzy git log → show commit with delta
flog() {
  git log --oneline --color=always --decorate "$@" \
    | fzf --ansi --no-sort --preview 'git show --color=always {1}' \
          --preview-window right:60% \
          --bind 'enter:execute(git show {1} | less -R)'
}

# Live ripgrep → fzf → open in $EDITOR at the matching line
frg() {
  local sel
  sel="$(rg --color=always --line-number --no-heading --smart-case "${*:-}" 2>/dev/null \
    | fzf --ansi --disabled --query "${*:-}" \
          --bind "change:reload:rg --color=always --line-number --no-heading --smart-case {q} || true" \
          --delimiter : \
          --preview 'bat --color=always --highlight-line {2} {1}' \
          --preview-window 'right:60%:+{2}-/2')" || return
  ${EDITOR:-nvim} "+${${sel#*:}%%:*}" "${sel%%:*}"
}

# Fuzzy kill process
fkill() {
  local pids
  pids="$(ps -eo pid,user,%cpu,%mem,cmd --sort=-%cpu | sed 1d | fzf -m | awk '{print $1}')" || return
  [[ -n $pids ]] && echo "$pids" | xargs kill -"${1:-15}"
}

# What's listening on a port:  port 3000
port() { ss -tulpn | grep -E ":${1}\b" }

# Lightweight extract (common formats)
extract() {
  local f
  for f in "$@"; do
    [[ -f $f ]] || { echo "extract: '$f' is not a valid file" >&2; continue; }
    case $f in
      *.tar.bz2|*.tbz2) tar xjf "$f" ;;
      *.tar.gz|*.tgz)   tar xzf "$f" ;;
      *.tar.xz|*.txz)   tar xJf "$f" ;;
      *.tar.zst)        tar --zstd -xf "$f" ;;
      *.tar)            tar xf "$f" ;;
      *.bz2)            bunzip2 "$f" ;;
      *.gz)             gunzip "$f" ;;
      *.zip)            unzip "$f" ;;
      *.rar)            unrar x "$f" ;;
      *.7z)             7z x "$f" ;;
      *.xz)             unxz "$f" ;;
      *.zst)            unzstd "$f" ;;
      *) echo "extract: unknown archive type: $f" >&2 ;;
    esac
  done
}
alias x='extract'

# Esc-Esc → prepend sudo (OMZ sudo plugin behavior)
_sudo_widget() {
  [[ -z $BUFFER ]] && zle up-history
  if [[ $BUFFER == sudo\ * ]]; then
    LBUFFER="${LBUFFER#sudo }"
  else
    LBUFFER="sudo $LBUFFER"
  fi
}
zle -N _sudo_widget
bindkey '\e\e' _sudo_widget

# -----------------------------------------------------------------------------
# Key bindings
# -----------------------------------------------------------------------------
bindkey -e
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# -----------------------------------------------------------------------------
# Local overrides
# -----------------------------------------------------------------------------
[[ -f $HOME/.zshrc.local ]] && source $HOME/.zshrc.local
