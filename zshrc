# ~/.zshrc

HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=10000
setopt APPEND_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
setopt AUTO_CD PROMPT_SUBST

autoload -U colors && colors
autoload -Uz compinit && compinit

export EDITOR=vim
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"

parse_git_branch() {
    git branch 2>/dev/null | sed -n 's/^\* \(.*\)/ (\1)/p'
}
PROMPT='%{$fg[cyan]%}%n%{$reset_color%} %{$fg[blue]%}%~%{$fg[magenta]%}$(parse_git_branch)%{$reset_color%} %# '

alias ll='ls -lah'
alias la='ls -a'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline -20'
alias gco='git checkout'
alias gp='git pull'

# swift / xcode
alias xb='xcodebuild -quiet'
alias swt='swift test'
alias swr='swift run'
alias derived='rm -rf ~/Library/Developer/Xcode/DerivedData/*'

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
