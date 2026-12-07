# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias c='cd ~/code'
alias ll='ls -alF --group-directories-first'
alias la='ls -A'

# Git
alias gs='git status -sb'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gc='git commit'
alias gp='git push'

# Safety: ask before overwriting
alias cp='cp -i'
alias mv='mv -i'

# Make a folder and enter it
mkcd() { mkdir -p "$1" && cd "$1"; }

# Prompt: user@host:path (git-branch)$
parse_git_branch() { git branch --show-current 2>/dev/null | sed 's/.*/ (&)/'; }
PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[33m\]$(parse_git_branch)\[\e[0m\]\$ '

# Bigger, shared history
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoredups:erasedups
shopt -s histappend
