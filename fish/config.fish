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

end

# BEGIN gtrash integration
if status is-interactive
    set -gx GTRASH_HOME_TRASH_DIR "$HOME/.local/share/Trash"
    set -gx GTRASH_ONLY_HOME_TRASH false
    set -gx GTRASH_HOME_TRASH_FALLBACK_COPY false

    alias rm='gtrash put --rm-mode'
end
# END gtrash integration


