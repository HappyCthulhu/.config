function timer --description "CLI timer with notification and sound"
    if test (count $argv) -lt 1
        echo "Usage: timer <duration> [message]"
        return 1
    end

    set duration $argv[1]

    if test (count $argv) -ge 2
        set message (string join " " $argv[2..-1])
    else
        set message "Timer finished ($duration)"
    end

    termdown $duration && begin
        notify-send -u critical "$message"
        pw-play /usr/share/sounds/freedesktop/stereo/complete.oga >/dev/null 2>&1 &
        disown
    end
end

