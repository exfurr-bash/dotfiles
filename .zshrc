#
# ~/.zshrc — Furry Mocha
# zsh leve: plugins do Arch + Starship, sem Oh My Zsh.
#

# ─────────────────────────────────────────────────────────────
# Histórico
# ─────────────────────────────────────────────────────────────
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000

setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS

# ─────────────────────────────────────────────────────────────
# Navegação e qualidade de vida
# ─────────────────────────────────────────────────────────────
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt PUSHD_SILENT
setopt INTERACTIVE_COMMENTS
setopt COMPLETE_IN_WORD
setopt ALWAYS_TO_END
setopt AUTO_MENU
setopt NO_BEEP
unsetopt FLOW_CONTROL

KEYTIMEOUT=1

# ─────────────────────────────────────────────────────────────
# Completions
# ─────────────────────────────────────────────────────────────
zmodload zsh/complist

autoload -Uz compinit
compinit -i

zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.cache/zsh"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' list-colors 'di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=34;42'
zstyle ':completion:*:descriptions' format '%F{magenta}%B%d%f%b'
zstyle ':completion:*:messages' format '%F{yellow}%d%f'
zstyle ':completion:*:warnings' format '%F{red}%d%f'

# ─────────────────────────────────────────────────────────────
# Plugins zsh
# ─────────────────────────────────────────────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_USE_ASYNC=1
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

bindkey -e
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^P' history-substring-search-up
bindkey '^N' history-substring-search-down
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[Z' reverse-menu-complete

# fzf — Ctrl+R, Ctrl+T e Alt+C
if (( $+commands[fzf] )) && [[ -t 0 && -t 1 ]]; then
  source <(fzf --zsh)
fi

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS="--height 60% --layout=reverse --border=rounded --info=inline-right --prompt='🐾 ' --pointer='❯' --marker='✓' --color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8,fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5c2e7,marker:#a6e3a1,fg+:#cdd6f4,preview-bg:#181825,prompt:#cba6f7,hl+:#f38ba8,selected-bg:#45475a,border:#6c7086"
export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range=:200 {}' --preview-window=right:60%:border-left"
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window=down:30%:wrap"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --icons=auto --color=always {}'"

# zoxide — `z pasta` para pular diretórios frequentes
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh --cmd z)"
fi

# syntax highlighting por último entre os widgets
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
ZSH_HIGHLIGHT_STYLES[command]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=magenta'
ZSH_HIGHLIGHT_STYLES[alias]='fg=magenta'
ZSH_HIGHLIGHT_STYLES[function]='fg=magenta'
ZSH_HIGHLIGHT_STYLES[path]='fg=cyan,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=yellow'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=green'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=green'
ZSH_HIGHLIGHT_STYLES[comment]='fg=242'

# ─────────────────────────────────────────────────────────────
# Cores para man / less
# ─────────────────────────────────────────────────────────────
export LESS_TERMCAP_mb=$'\e[1;35m'
export LESS_TERMCAP_md=$'\e[1;35m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;44;37m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;36m'
export LESS_TERMCAP_ue=$'\e[0m'

# ─────────────────────────────────────────────────────────────
# Aliases — listagem e leitura
# ─────────────────────────────────────────────────────────────
alias ls='eza --icons=auto --group-directories-first'
alias l='eza -l --icons=auto --group-directories-first'
alias ll='eza -lh --icons=auto --group-directories-first --git'
alias la='eza -lah --icons=auto --group-directories-first --git'
alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
alias tree='eza --tree --level=3 --icons=auto --group-directories-first'

alias cat='bat --style=plain --paging=never'
alias catn='bat --style=numbers --paging=never'
alias f='fd'
alias grep='grep --color=auto'
alias diff='diff --color=auto'
alias ip='ip -color=auto'

# ─────────────────────────────────────────────────────────────
# Aliases — sistema
# ─────────────────────────────────────────────────────────────
alias pac='sudo pacman'
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias remove='sudo pacman -Rns'
alias search='pacman -Ss'
alias sysinfo='fastfetch --config ~/.config/fastfetch/config.jsonc'

alias df='df -h'
alias du='du -h'
alias free='free -h'
alias ports='ss -tulpn'
alias path='print -l $path'
alias open='xdg-open'
alias edit='micro'
alias rm='rm -I --preserve-root'

# ─────────────────────────────────────────────────────────────
# Aliases — navegação e git
# ─────────────────────────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias reload='exec zsh'
alias q='exit'
alias c='clear'
alias please='pls'
alias p='paw'

alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -15'
alias gd='git diff'

# ─────────────────────────────────────────────────────────────
# Funções fofas
# ─────────────────────────────────────────────────────────────
paw() {
  local -a msgs=(
    "mrrp! 🐾"
    "nya~ ✨"
    "purrfeito! 💜"
    "paw-sitivamente incrível!"
    "big stretch! 🐈"
    "ronronado de aprovação~"
    "cauda abanando de felicidade!"
  )
  print -P "%F{magenta}${msgs[$((RANDOM % ${#msgs[@]} + 1))]}%f"
}

pls() {
  if (( $# == 0 )); then
    print -P "%F{yellow}🐾 Uso: pls <comando>%f"
    return 1
  fi
  print -P "%F{magenta}🐾 pedindo com jeitinho...%f"
  sudo "$@"
}

mkcd() {
  if (( $# == 0 )); then
    print -P "%F{yellow}🐾 Uso: mkcd <pasta>%f"
    return 1
  fi
  mkdir -p -- "$1" && cd -- "$1"
}

cleanup() {
  local -a orphans
  orphans=(${(f)"$(pacman -Qtdq 2>/dev/null)"})
  orphans=(${orphans:#})
  if (( ${#orphans} > 0 )); then
    print -P "%F{cyan}🐾 Removendo ${#orphans} pacote(s) órfão(s)...%f"
    sudo pacman -Rns "${orphans[@]}"
  else
    print -P "%F{green}🐾 Nenhum órfão para limpar.%f"
  fi
}

ajuda() {
  local -a rows=(
    "ls · ll · la · lt|listar arquivos com ícones"
    "cat arquivo|ver colorido (bat)"
    "f nome|buscar arquivos (fd)"
    "rg texto|buscar conteúdo (ripgrep)"
    "z pasta|pular para pasta frequente"
    "Ctrl+R|buscar no histórico (fzf)"
    "update|atualizar o sistema"
    "install pacote|instalar pacote"
    "remove pacote|remover pacote"
    "search termo|buscar pacote"
    "cleanup|limpar pacotes órfãos"
    "pls comando|rodar com sudo"
    "mkcd pasta|criar e entrar na pasta"
    "sysinfo|ver informações do sistema"
    "reload|recarregar o zsh"
    "paw|mensagem fofa"
  )
  print -P "%F{magenta}%B🐾  Guia rápido do terminal%f%b"
  print -P "%F{blue}──────────────────────────────────────────────%f"
  local row cmd desc
  for row in "${rows[@]}"; do
    cmd="${row%%|*}"
    desc="${row#*|}"
    print -P "  %F{cyan}${(r:20:)cmd}%f ${desc}"
  done
  print -P "%F{blue}──────────────────────────────────────────────%f"
  print -P "  %F{green}Tab%f completar · %F{green}Ctrl+C%f cancelar · %F{green}Ctrl+L%f limpar"
}

# ─────────────────────────────────────────────────────────────
# Prompt
# ─────────────────────────────────────────────────────────────
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi

# ─────────────────────────────────────────────────────────────
# Banner fofo ao abrir o terminal
# FURRY_FASTFETCH=0 desativa.
# ─────────────────────────────────────────────────────────────
if [[ -t 1 && ${FURRY_FASTFETCH:-1} != 0 ]] && (( $+commands[fastfetch] )); then
  if (( ${COLUMNS:-80} >= 80 )); then
    fastfetch --config "$HOME/.config/fastfetch/config.jsonc"
  fi
fi

# >>> Codex installer >>>
export PATH="/home/iris/.local/bin:$PATH"
# <<< Codex installer <<<
