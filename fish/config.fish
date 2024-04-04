fish_vi_key_bindings
set HISTTIMEFORMAT "%d/&m/%y %T"
#set fish_plugins autojump vi-mode

#\c - CTRL, \e - ALT, "-M" insert указывается в режиме ввода, без insert - в визуальном режиме

# peco: поиск по истории по ctrl+r
function peco_select_history
  if test (count $argv) = 0
    set peco_flags --layout=bottom-up
  else
    set peco_flags --layout=bottom-up --query "$argv"
  end

  history|peco $peco_flags|read foo

  if [ $foo ]
    commandline $foo
  else
    commandline ''
  end
end

function fish_user_key_bindings
    bind -M insert \eb prevd-or-backward-word

    bind -M insert \cf forward-char
    bind \cf forward-char

    bind -M insert \ef forward-word
    bind \ef forward-word

    #    bind \cr -M insert peco_select_history

    bind -M insert \cn ranger
    bind \cn ranger

    bind --preset u up-or-search
    bind --preset \cr down-or-search

    bind -M insert \ct _new_shell    
    bind \ct _new_shell

end

direnv hook fish | source
#set -g direnv_fish_mode eval_on_arrow


set LS_COLORS 'ow=01;30;46:*.py=38;5;175:*.json=38;5;222:*.zip=38;5;43:*.gz=38;5;43:*.deb=38;5;43:*.xz=38;5;43:*.xz=38;5;43:*.pdf=38;5;203:*.txt=38;5;203:*.docx=38;5;203:*.html=38;5;203:*.xlxs=38;5;203'
# прикольный красный: 38;5;203



alias rm='rm -iv'
alias cp='cp -i'
alias mv='mv -i'
alias v="/usr/bin/vim"
alias sv="sudo /usr/bin/vim"
alias n="/usr/bin/nvim"
alias sn="sudo /usr/bin/nvim"
alias s="sudo"
alias c="/usr/bin/cat"
alias b="/usr/bin/bat"
alias mkdir="mkdir -v"
alias m="mkdir -v"
alias mv="mv -v"
alias rg="rg -i"
alias t="touch"

#alias xc="xclip -sel c"

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

alias gchb="git checkout -b"
alias gco="git commit"
alias gst="git status"
alias gsw="git switch"
alias gp="git pull"
alias sp="sudo pacman"
alias dr="dragon -a -x"

alias laz="lazydocker"

#if test -f /root/.autojump/share/autojump/autojump.fish; . /root/.autojump/share/autojump/autojump.fish; end
#
#begin
#    set --local AUTOJUMP_PATH $HOME/.autojump/share/autojump/autojump.fish
#    if test -e $AUTOJUMP_PATH
#        source $AUTOJUMP_PATH
#    end
#end


#set --export PYTHONPATH /bin/python3.11
#set python /bin/python3.11
#set -U Z_CMD "z"
if test -f /home/valera/.autojump/share/autojump/autojump.fish; . /home/valera/.autojump/share/autojump/autojump.fish; end
set EDITOR nvim
#autojump
pyenv init - | source
tmux
#tmux attach-session -t default || tmux new-session -s default
mcfly init fish | source
set -gx MCFLY_KEY_SCHEME vim
export MCFLY_FUZZY=2
export MCFLY_RESULTS=100
set -gx MCFLY_PROMPT "❯"

set SDL_VIDEODRIVER wayland
set _JAVA_AWT_WM_NONREPARENTING 1
set QT_QPA_PLATFORM wayland
set XDG_CURRENT_DESKTOP sway
set XDG_SESSION_DESKTOP sway
