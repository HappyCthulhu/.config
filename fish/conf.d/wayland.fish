# Получаем ID текущего пользователя
# set user_id (id -u)

# Пути к возможным сокетам Wayland
#set socket_path_0 /run/user/$user_id/wayland-0
#set socket_path_1 /run/user/$user_id/wayland-1


# Всегда экспортируем DISPLAY, подхваченный от оболочки

# Указываем на файл с MIT-MAGIC-COOKIE (тот же, что создаёт Sway)
if test -z "$XAUTHORITY"
    set -x XAUTHORITY $HOME/.Xauthority
end

