function yazi
    set tmp (mktemp -t "yazi-cwd.XXXXXX")

    set oldpwd $PWD

    command yazi $argv --cwd-file="$tmp"

    if test -f "$tmp"
        read -l cwd < "$tmp"

        if test -n "$cwd"; and test "$cwd" != "$oldpwd"
            cd "$cwd"

            set old (string replace $HOME "~" $oldpwd)
            set new (string replace $HOME "~" $cwd)

            echo "$old → $new"
        end

        command rm -f "$tmp"
    end

    commandline -f repaint
end
