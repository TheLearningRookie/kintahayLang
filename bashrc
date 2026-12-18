# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
# =============================================
# REMAPPING KEYS
# ==============================================

alias ll='ls -la'
alias wer='exit'
alias ..='cd ..'
alias ...='cd ../..'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias hom='cd ~'
alias df='df -h'
alias cl='clear'

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
[[ -r "$HOME/.grok/completions/bash/grok.bash" ]] && source "$HOME/.grok/completions/bash/grok.bash"
# <<< grok installer <<<
#
#
# ADD TIMESTAMPS on TERMINAL
# export PS1='\[\D{%a}|\D{%d}/\D{%m}|\D{%H}:\D{%M}] \u@\h:\w$ '
export PS1='\[\e[48;5;108;38;5;235m\]\D{%a}\[\e[48;5;175;38;5;235m\]\D{%d}/\D{%m}\[\e[48;5;167;38;5;235m\]\D{%H}:\D{%M}\[\e[48;5;142;38;5;235m\]\u@\h\[\e[48;5;237;38;5;223m\]\w\[\e[0m\] \$ '

# =============================================
# FOLDERS AND FILES SOFT VISUAL TONE
# ==============================================

# ----- Base Gruvbox Colors -----
export GB_BG0="#282828"
export GB_BG1="#3c3836"
export GB_BG2="#504945"

export GB_FG0="#fbf1c7"
export GB_FG1="#ebdbb2"
export GB_FG2="#d5c4a1"

export GB_RED="#fb4934"
export GB_GREEN="#b8bb26"
export GB_YELLOW="#fabd2f"
export GB_BLUE="#83a598"
export GB_PURPLE="#d3869b"
export GB_AQUA="#8ec07c"
export GB_ORANGE="#fe8019"
export GB_GRAY="#928374"

# ----- Less eye strain -----
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;33m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[48;5;237m\e[38;5;223m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;32m'
# ----- Colored grep -----
export GREP_COLORS='ms=01;33'


# ----- LS Colors -----

# Gruvbox-ish LS_COLORS
export LS_COLORS="\
di=38;5;174;48;5;237:\
ln=38;5;175:\
so=38;5;214:\
pi=38;5;208:\
ex=38;5;142:\
bd=38;5;214:\
cd=38;5;214:\
su=38;5;167:\
sg=38;5;167:\
tw=38;5;108:\
ow=38;5;108:\
*.tar=38;5;214:\
*.zip=38;5;214:\
*.gz=38;5;214:\
*.jpg=38;5;175:\
*.png=38;5;175:\
*.mp4=38;5;208:\
*.mp3=38;5;142"
# ----- Optional: softer terminal cursor -----
printf '\e[5 q'



# =============================================
# SSH PROFILE WHEN LOGGING-IN
# ============================================
#
export PATH="$PATH:/mnt/wsl/docker-desktop/cli-tools/usr/bin:/mnt/c/Program Files/Docker/Docker/resources/bin"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
