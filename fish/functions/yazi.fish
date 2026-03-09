function yazi
    set tmp (mktemp -t "yazi-cwd.XXXXXX")

    command yazi $argv --cwd-file="$tmp"

    if test -f "$tmp"
        set cwd (cat "$tmp")
        if test -n "$cwd"
            cd "$cwd"
        end
        rm -f "$tmp"
    end
end
