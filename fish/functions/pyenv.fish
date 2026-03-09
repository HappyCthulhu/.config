# lazy loading
function pyenv --wraps pyenv
    functions -e pyenv

    set -gx PYENV_ROOT $HOME/.pyenv
    fish_add_path $PYENV_ROOT/bin

    if not command -sq pyenv
        echo "pyenv not found" >&2
        return 127
    end

    command pyenv init - --no-rehash | source
    command pyenv $argv
end
