function fish_user_key_bindings
    bind -M insert \eb prevd-or-backward-word

    bind -M insert \cf forward-char
    bind \cf forward-char

    bind -M insert \ef forward-word
    bind \ef forward-word

    #    bind \cr -M insert peco_select_history

    bind -M insert \cn yazi
    bind \cn yazi

    bind --preset u up-or-search
    bind --preset \cr down-or-search

    bind -M insert \ct _new_shell    
    bind \ct _new_shell

end


