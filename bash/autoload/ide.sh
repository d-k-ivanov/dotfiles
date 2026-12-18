#!/usr/bin/env bash

# alias gvim='nvim-qt'
# alias  vim='nvim'

function idea() {
    local dir
    dir="${*:-./}"

    if [[ -f "${HOME}/.local/bin/idea" ]]; then
        nohup "${HOME}/.local/bin/idea" "$dir" >/dev/null 2>&1 &
    elif [[ -f "${HOME}/.local/share/JetBrains/Toolbox/scripts/idea" ]]; then
        nohup "${HOME}/.local/share/JetBrains/Toolbox/scripts/idea" "$dir" >/dev/null 2>&1 &
    elif [[ -f "/usr/bin/idea" ]]; then
        nohup /usr/bin/idea "$dir" >/dev/null 2>&1 &
    elif [[ -f "/opt/intellij-idea-ultimate/bin/idea" ]]; then
        nohup /opt/intellij-idea-ultimate/bin/idea "$dir" >/dev/null 2>&1 &
    elif [[ -f "/snap/bin/idea" ]]; then
        nohup /snap/bin/idea "$dir" >/dev/null 2>&1 &
    else
        echo "Idea executable not found"
    fi
    disown
}

function clion() {
    local dir
    dir="${*:-./}"

    if [[ -f "${HOME}/.local/bin/clion" ]]; then
        nohup "${HOME}/.local/bin/clion" "$dir" >/dev/null 2>&1 &
    elif [[ -f "${HOME}/.local/share/JetBrains/Toolbox/scripts/clion" ]]; then
        nohup ${HOME}/.local/share/JetBrains/Toolbox/scripts/clion "$dir" >/dev/null 2>&1 &
    elif [[ -f "/usr/bin/clion" ]]; then
        nohup /usr/bin/clion "$dir" >/dev/null 2>&1 &
    elif [[ -f "/opt/clion/bin/clion" ]]; then
        nohup /opt/clion/bin/clion "$dir" >/dev/null 2>&1 &
    elif [[ -f "/snap/bin/clion" ]]; then
        nohup /snap/bin/clion "$dir" >/dev/null 2>&1 &
    else
        echo "Clion executable not found"
    fi
    disown
}

if command -v code-insiders >/dev/null; then
    alias e="code-insiders "
else
    alias e="code "
fi
alias icode="e "

alias ee="e ."
alias ww="e ~/ws/my/workspace"

# alias vss='clion .'
alias vssp="cp -rf ${WORKSPACE}/my/dotfiles/data/cmake/CMakePresets-Linux-GCC.json ./CMakePresets.json && ee "
