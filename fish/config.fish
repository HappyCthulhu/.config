fish_vi_key_bindings
set HISTTIMEFORMAT "%d/&m/%y %T"
set fish_plugins autojump vi-mode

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

    bind \cr -M insert peco_select_history

    bind -M insert \cn ranger
    bind \cn ranger

    bind --preset u up-or-search
    bind --preset \cr down-or-search

    bind -M insert \ct _new_shell    
    bind \ct _new_shell

end

direnv hook fish | source
set -g direnv_fish_mode eval_on_arrow


set LS_COLORS 'ow=01;30;46:*.py=38;5;175:*.json=38;5;222:*.zip=38;5;43:*.gz=38;5;43:*.deb=38;5;43:*.xz=38;5;43:*.xz=38;5;43:*.pdf=38;5;203:*.txt=38;5;203:*.docx=38;5;203:*.html=38;5;203:*.xlxs=38;5;203'
# прикольный красный: 38;5;203

set -Ux PYENV_ROOT $HOME/.pyenv
set -U fish_user_paths $PYENV_ROOT/bin $fish_user_paths

pyenv init - | source

alias brew="env PATH=(string replace (pyenv root)/shims '' \"\$PATH\") brew"
alias rm='rm -iv'
alias cp='cp -i'
alias mv='mv -i'
alias v="/usr/bin/vim"
alias sv="sudo /usr/bin/vim"
alias n="/usr/bin/nvim"
alias sn="sudo /usr/bin/nvim"
alias c="/usr/bin/cat"
alias b="/usr/bin/bat"

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

#if test -f /root/.autojump/share/autojump/autojump.fish; . /root/.autojump/share/autojump/autojump.fish; end

begin
    set --local AUTOJUMP_PATH $HOME/.autojump/share/autojump/autojump.fish
    if test -e $AUTOJUMP_PATH
        source $AUTOJUMP_PATH
    end
end

keychain --eval ~/.ssh/git | source
keychain --eval ~/.ssh/gitlab | source
