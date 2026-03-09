function wlc
    if isatty stdin
        if test (count $argv) -eq 0
            echo "Usage: wlc <file>"
            return 1
        end
        wl-copy < $argv[1]
    else
        wl-copy
    end
end
