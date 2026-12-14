# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Load zsh options, keybindings, and completion
[[ -f /usr/share/omarchy-zsh/shell/zoptions ]] && source /usr/share/omarchy-zsh/shell/zoptions

# Load shared shell configuration (aliases, functions, environment, tool init)
[[ -f /usr/share/omarchy-zsh/shell/all ]] && source /usr/share/omarchy-zsh/shell/all

# Add your own customizations below
#
# Make an alias for invoking commands you use constantly
# alias p='python'
# alias cx="claude --permission-mode=plan --allow-dangerously-skip-permissions"

source ~/.config/zsh/docker-compose.plugin.zsh
source ~/.config/zsh/docker.plugin.zsh
source ~/.config/zsh/git.plugin.zsh
source ~/.config/zsh/rsync.plugin.zsh

alias la='ls -lah'
alias ssh='ssh -A'
alias yc='yay -Sc'
# alias git='LANG=en_US git'
alias gcl='LANG=en_US git branch --merged | grep -v master | xargs git branch -D'
alias gcd='LANG=en_US git branch -r --merged | grep -v master | sed "s/origin\///" | xargs -n 1 echo'
alias gcr='LANG=en_US git branch -r --merged | grep -v master | sed "s/origin\///" | xargs -n 1 git push --delete origin'
alias http-server='python3 -m http.server 8000'
# alias pcoff='pre-commit uninstall && pre-commit uninstall --hook-type commit-msg'
# alias pcon='pre-commit install -f && pre-commit install --hook-type commit-msg -f'

# Emacs-style command line editing
bindkey -e

# Home / End
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[OH' beginning-of-line
bindkey '^[OF' end-of-line
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line

# Ctrl + Arrow: move between words
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word
