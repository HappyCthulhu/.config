# name: Default (tuned, with virtualenv color segment + VENV_NAME override)
# author: Lily Ballard (+ tweak by ChatGPT for VENV_NAME)

function fish_prompt --description 'Write out the prompt'
    # --- pipeline / status bookkeeping (как в дефолте) ---
    set -l last_pipestatus $pipestatus
    set -lx __fish_last_status $status
    set -l normal (set_color normal)

    set -q fish_color_status; or set -g fish_color_status red
    set -l color_cwd $fish_color_cwd
    set -l suffix '>'

    if functions -q fish_is_root_user; and fish_is_root_user
        if set -q fish_color_cwd_root
            set color_cwd $fish_color_cwd_root
        end
        set suffix '#'
    end

    # --- VENV SEGMENT (с поддержкой VENV_NAME) ---
    set -q fish_color_virtualenv; or set -g fish_color_virtualenv blue
    set -l venv_out ""

    if set -q VENV_NAME
        # если явно указана переменная VENV_NAME — используем её
        set venv_out (string join '' (set_color $fish_color_virtualenv) "(" $VENV_NAME ")" $normal " ")
    else if set -q VIRTUAL_ENV_PROMPT
        # если активен venv с кастомным prompt (например poetry)
        set venv_out (string join '' (set_color $fish_color_virtualenv) "(" $VIRTUAL_ENV_PROMPT ")" $normal " ")
    else if set -q VIRTUAL_ENV
        # обычный venv без кастомного имени
        set venv_out (string join '' (set_color $fish_color_virtualenv) "(" (basename "$VIRTUAL_ENV") ")" $normal " ")
    end

    # --- pipestatus, как в дефолтной теме ---
    set -l bold_flag --bold
    set -q __fish_prompt_status_generation; or set -g __fish_prompt_status_generation $status_generation
    if test $__fish_prompt_status_generation = $status_generation
        set bold_flag
    end
    set __fish_prompt_status_generation $status_generation
    set -l status_color (set_color $fish_color_status)
    set -l statusb_color (set_color $bold_flag $fish_color_status)
    set -l prompt_status (__fish_print_pipestatus "[" "]" "|" "$status_color" "$statusb_color" $last_pipestatus)

    # --- финальная сборка ---
    echo -n -s \
        $venv_out \
        (prompt_login) ' ' \
        (set_color $color_cwd) (prompt_pwd) $normal \
        (fish_vcs_prompt) $normal " " \
        $prompt_status " " $suffix " "
end
