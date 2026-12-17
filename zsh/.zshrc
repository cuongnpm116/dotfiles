bindkey -v

export MANPAGER='nvim +Man!'
export NVM_DIR="$HOME/.nvm"

alias ls='ls --color=auto -lah'
alias grep='grep --color=auto'

PROMPT=$'[%n@%m %~]\n❯ '

autoload -Uz compinit
fpath=(/usr/share/zsh/site-functions $fpath)

# Completion options
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

compinit

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (keep last)
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

