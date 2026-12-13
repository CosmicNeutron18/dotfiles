#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Default editor
export EDITOR=nano

# History improvements (remember more commands, ignore duplicates)
HISTSIZE=5000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth

# Colorful output
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Useful navigation & listing aliases
alias ll='ls -lah --color=auto'
alias la='ls -la --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias dots='cd ~/dotfiles'

# Git & Arch shortcuts
alias gs='git status'
alias gd='git diff'
alias update='sudo pacman -Syu'

# Pure-Bash Git branch helper for the prompt
parse_git_branch() {
    local branch
    branch=$(git branch --show-current 2>/dev/null)
    [ -n "$branch" ] && printf " (%s)" "$branch"
}

# Prompt using Kitty's Catppuccin colors:
# Green user@host | Blue full path | Pink (git-branch) | Teal $
# Note: \[ \] tells Bash not to count color codes as visible characters (prevents line-wrapping bugs!)
# Note: Single quotes keep $(parse_git_branch) updating every time you cd!
PS1='\[\e[32m\]\u@\h \[\e[1;34m\]\w\[\e[35m\]$(parse_git_branch) \[\e[36m\]\$\[\e[0m\] '

# Start ProtonVPN service on demand and launch the GUI detached from Kitty
vpn() {
    sudo systemctl start proton.VPN.service || return 1
    nohup protonvpn-app >/dev/null 2>&1 &
    disown
}
alias vpn-off='sudo systemctl stop proton.VPN.service'
