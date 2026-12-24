# ~/.zshrc — Zsh configuration

# ---------------------------------------------------------------- history --
HISTFILE=$HOME/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS
setopt SHARE_HISTORY EXTENDED_HISTORY
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS INTERACTIVE_COMMENTS

# -------------------------------------------------------------- completion --
zmodload zsh/complist
autoload -Uz compinit
if [[ -n $HOME/.zcompdump(#qN.mh+24) || ! -f $HOME/.zcompdump ]]; then
  compinit -d "$HOME/.zcompdump"
else
  compinit -C -d "$HOME/.zcompdump"
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
eval "$(dircolors -b)"
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' use-cache on
[[ -d $HOME/.cache/zsh ]] || mkdir -p "$HOME/.cache/zsh"
zstyle ':completion:*' cache-path "$HOME/.cache/zsh/zcompcache"

# ---------------------------------------------------------------- keybinds --
# Up/Down: search history by what has been typed so far
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[OA' history-search-backward
bindkey '^[OB' history-search-forward

# ----------------------------------------------------------------- plugins --
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_USE_ASYNC=1

PLUGIN_DIR=$HOME/.local/share/zsh/plugins
# System packages take precedence when installed via pacman.
if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
elif [[ -r $PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source $PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# zsh-syntax-highlighting must be sourced last.
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
elif [[ -r $PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source $PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# ------------------------------------------------------------------- prompt --
setopt PROMPT_SUBST
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats ' %F{magenta}git:(%b)%f'
zstyle ':vcs_info:git:*' actionformats ' %F{magenta}git:(%b|%a)%f'
precmd() { vcs_info }

PROMPT='%F{green}%n@%m%f %F{blue}%~%f${vcs_info_msg_0_}
%(?.%F{green}.%F{red})%#%f '

# ------------------------------------------------------------------ aliases --
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -la'
alias grep='grep --color=auto'
alias ..='cd ..'

# --------------------------------------------------------------------- PATH --
typeset -U path PATH
path=(
  $HOME/.opencode/bin
  $HOME/.local/bin
  $HOME/go/bin
  $path
)
export PATH
export EDITOR=${EDITOR:-ox}
export VISUAL=${VISUAL:-ox}

# ----------------------------------------------------------------- starship --
eval "$(starship init zsh)"

. "$HOME/.local/share/../bin/env"
