bindkey -v

export MANPAGER='nvim +Man!'

alias ls='ls --color=auto -lah'
alias grep='grep --color=auto'

PROMPT=$'[%n@%m %~]\n❯ '

autoload -Uz compinit
compinit

export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

