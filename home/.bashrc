#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# >>> ronin-setup >>>
export PATH="$HOME/.local/bin:$PATH"
if [ "$TERM" = "linux" ]; then
    PS1='\u > '
else
    ARROW=$(printf '\u276f')
    PS1="\[\e[36m\]\u \[\e[35m\]${ARROW}\[\e[0m\] "
fi
alias ff=fastfetch
# <<< ronin-setup <<<
