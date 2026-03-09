# === AutoVenv (fish) — полный файл ===
# (1) базовые настройки
if status is-interactive
  test -z "$autovenv_announce"; and set -g autovenv_announce "yes"
  test -z "$autovenv_enable";   and set -g autovenv_enable   "yes"
  test -z "$autovenv_dir";      and set -g autovenv_dir      ".venv"
end

# (2) опционально подгрузить .envrc (direnv) перед чтением autovenv_dir
function __autovenv_maybe_load_direnv
  if not set -q autovenv_use_direnv
    set -g autovenv_use_direnv "yes"
  end
  if test "$autovenv_use_direnv" = "yes"; and type -q direnv
    direnv export fish | source
  end
end

# (3) выбрать имя каталога venv с приоритетами:
#   1) $autovenv_dir из .envrc/direnv в текущем дереве
#   2) содержимое файла .autovenv_dir (ищем вверх по дереву)
#   3) глобальный $autovenv_dir
#   4) ".venv"
function __autovenv_resolve_dirname
  set -l _name ""

  __autovenv_maybe_load_direnv

  if set -q autovenv_dir; and test -n "$autovenv_dir"
    set _name "$autovenv_dir"
  end

  if test -z "$_name"
    set -l _tree (pwd)
    while test "$_tree" != "/"
      if test -f "$_tree/.autovenv_dir"
        set _name (string trim (cat "$_tree/.autovenv_dir"))
        break
      end
      set _tree (dirname "$_tree")
    end
  end

  if test -z "$_name"
    if set -q autovenv_dir; and test -n "$autovenv_dir"
      set _name "$autovenv_dir"
    else
      set _name ".venv"
    end
  end

  echo "$_name"
end

# (4) основная логика из оригинального плагина
function applyAutoenv
  # выключено или неинтерактив — выходим
  test ! "$autovenv_enable" = "yes"; or not status is-interactive; and return

  set _tree (pwd)
  while test $_tree != "/"
    # ИСПОЛЬЗУЕМ резолвер вместо жёсткого $autovenv_dir
    set -l _dirname (__autovenv_resolve_dirname)
    set -l _activate (string join '/' "$_tree" "$_dirname" "bin/activate.fish")
    set -l _activate (string replace -a "//" "/" "$_activate")

    if test -e "$_activate"
      set _source "$_activate"
      if test "$autovenv_announce" = "yes"
        set -g __autovenv_old $__autovenv_new
        set -g __autovenv_new (basename $_tree)
      end
      break
    end

    set _tree (dirname $_tree)
  end

  # Если venv найден и мы ещё не активированы — активируем
  if test \( -z "$VIRTUAL_ENV" -o "$_autovenv_initialized" = "0" \) -a -e "$_source"
    source "$_source"
    if test "$autovenv_announce" = "yes"
      echo "Activated Virtual Environment ($__autovenv_new)"
    end

  # Иначе, если уже есть активный venv — проверим, не ушли ли мы из его дерева
  else if test -n "$VIRTUAL_ENV"
    set _dir (string match -n "$VIRTUAL_ENV*" "$_source")
    # Вышли из каталога venv и нового не нашли — деактивируем
    if test -z "$_dir" -a ! -e "$_source"
      functions -q deactivate; and deactivate
      if test "$autovenv_announce" = "yes"
        echo "Deactivated Virtual Environment ($__autovenv_new)"
        set -e __autovenv_new
        set -e __autovenv_old
      end
    # Нашли другой venv — переключаемся
    else if test -z "$_dir" -a -e "$_source"
      functions -q deactivate; and deactivate
      source "$_source"
      if test "$autovenv_announce" = "yes"
        echo "Switched Virtual Environments ($__autovenv_old => $__autovenv_new)"
      end
    end
  end
end

# (5) хук на смену директории
function autovenv --on-variable PWD -d "Automatic activation of Python virtual environments"
  applyAutoenv
end

# (6) первичная активация при первом prompt
set --global _autovenv_initialized 0
function __autovenv_on_prompt --on-event fish_prompt
  if test "$_autovenv_initialized" = "0"
    applyAutoenv
    set --global _autovenv_initialized 1
  end
end
# === end ===
